"""Recover orphaned default CDK assets into a separate shared toolkit stack.

This is a non-destructive recovery: it creates a small stack and imports the existing default CDK
S3 bucket and ECR repository. With ``--complete-bootstrap`` and an account-scoped execution
policy ARN, it generates the standard CDK template, removes the obsolete bucket ACL property that
conflicts with BucketOwnerEnforced, and updates the stack with the default roles. It never deletes
or empties an asset store.
"""

from __future__ import annotations

import argparse
import json
import re
import shutil
import subprocess
import time
from pathlib import Path

try:
    import boto3
    from botocore.exceptions import ClientError
except ModuleNotFoundError as exc:  # pragma: no cover - depends on the caller's environment
    raise SystemExit(
        "boto3 is required; run this script with `uv run --extra web python`"
    ) from exc


def version_parameter(qualifier: str, version: str = "34") -> dict:
    return {
        "Type": "AWS::SSM::Parameter",
        "Properties": {
            "Type": "String",
            "Name": f"/cdk-bootstrap/{qualifier}/version",
            "Value": version,
        },
    }


def minimal_template(qualifier: str) -> dict:
    return {
        "AWSTemplateFormatVersion": "2010-09-09",
        "Description": "Recovery shell for shared CDK bootstrap resources",
        "Resources": {"CdkBootstrapVersion": version_parameter(qualifier)},
    }


def import_template(account: str, region: str, qualifier: str) -> dict:
    resources = minimal_template(qualifier)["Resources"]
    resources.update({
        "StagingBucket": {
            "Type": "AWS::S3::Bucket",
            "DeletionPolicy": "Retain",
            "UpdateReplacePolicy": "Retain",
            "Properties": {
                "BucketName": f"cdk-{qualifier}-assets-{account}-{region}",
            },
        },
        "ContainerAssetsRepository": {
            "Type": "AWS::ECR::Repository",
            "DeletionPolicy": "Retain",
            "UpdateReplacePolicy": "Retain",
            "Properties": {
                "RepositoryName": f"cdk-{qualifier}-container-assets-{account}-{region}",
            },
        },
    })
    return {
        "AWSTemplateFormatVersion": "2010-09-09",
        "Description": "Imported shared CDK bootstrap asset stores",
        "Resources": resources,
    }


def resources_to_import(account: str, region: str, qualifier: str) -> list[dict]:
    return [
        {
            "ResourceType": "AWS::S3::Bucket",
            "LogicalResourceId": "StagingBucket",
            "ResourceIdentifier": {
                "BucketName": f"cdk-{qualifier}-assets-{account}-{region}",
            },
        },
        {
            "ResourceType": "AWS::ECR::Repository",
            "LogicalResourceId": "ContainerAssetsRepository",
            "ResourceIdentifier": {
                "RepositoryName": f"cdk-{qualifier}-container-assets-{account}-{region}",
            },
        },
    ]


def stack_exists(client, stack_name: str) -> bool:
    try:
        client.describe_stacks(StackName=stack_name)
    except ClientError as exc:
        if exc.response.get("Error", {}).get("Code") == "ValidationError":
            return False
        raise
    return True


def _bootstrap_inputs(qualifier: str, execution_policy_arn: str) -> tuple[str, str]:
    """Validate the two values inserted into the fixed shell-free CDK command."""
    if not re.fullmatch(r"[A-Za-z0-9]{1,10}", qualifier):
        raise ValueError("qualifier must be 1-10 ASCII letters or digits")
    if not re.fullmatch(
        r"arn:[A-Za-z0-9-]+:iam::[0-9]{12}:policy/[A-Za-z0-9+=,.@_/-]+",
        execution_policy_arn,
    ):
        raise ValueError("execution policy must be an account-scoped IAM managed-policy ARN")
    if not shutil.which("npx"):
        raise SystemExit("npx is required to generate the CDK bootstrap template")
    return qualifier, execution_policy_arn


def patched_bootstrap_template(qualifier: str, execution_policy_arn: str) -> str:
    qualifier, execution_policy_arn = _bootstrap_inputs(qualifier, execution_policy_arn)
    # The literal argument array keeps user-supplied values as arguments; shell execution is off.
    result = subprocess.run(
        [
            "npx", "cdk", "bootstrap", "--show-template",
            "--qualifier", qualifier,
            "--cloudformation-execution-policies", execution_policy_arn,
        ],
        cwd=Path(__file__).resolve().parents[1] / "cdk",
        check=True,
        capture_output=True,
        text=True,
    )
    acl_line = "      AccessControl: Private\n"
    if result.stdout.count(acl_line) != 1:
        raise SystemExit("Unexpected CDK bootstrap template: private ACL line was not unique")
    return result.stdout.replace(acl_line, "")


def complete_bootstrap(
    client,
    stack_name: str,
    qualifier: str,
    execution_policy_arn: str,
) -> None:
    template = patched_bootstrap_template(qualifier, execution_policy_arn)
    try:
        client.update_stack(
            StackName=stack_name,
            TemplateBody=template,
            Parameters=[
                {"ParameterKey": "Qualifier", "ParameterValue": qualifier},
                {
                    "ParameterKey": "CloudFormationExecutionPolicies",
                    "ParameterValue": execution_policy_arn,
                },
                {"ParameterKey": "FileAssetsBucketKmsKeyId", "ParameterValue": "AWS_MANAGED_KEY"},
                {"ParameterKey": "PublicAccessBlockConfiguration", "ParameterValue": "true"},
            ],
            Capabilities=["CAPABILITY_NAMED_IAM"],
        )
    except ClientError as exc:
        message = exc.response.get("Error", {}).get("Message", "")
        if "No updates are to be performed" not in message:
            raise
    else:
        client.get_waiter("stack_update_complete").wait(StackName=stack_name)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--stack-name", default="SharedCDKToolkit")
    parser.add_argument("--qualifier", default="hnb659fds")
    parser.add_argument("--complete-bootstrap", action="store_true")
    parser.add_argument(
        "--execution-policy-arn",
        help="Account-scoped least-privilege policy for the recovered CloudFormation role",
    )
    parser.add_argument("--region", default="us-east-1")
    parser.add_argument("--profile")
    args = parser.parse_args()

    session = boto3.Session(profile_name=args.profile, region_name=args.region)
    identity = session.client("sts").get_caller_identity()
    account = identity["Account"]
    cloudformation = session.client("cloudformation")

    if not stack_exists(cloudformation, args.stack_name):
        cloudformation.create_stack(
            StackName=args.stack_name,
            TemplateBody=json.dumps(minimal_template(args.qualifier)),
        )
        cloudformation.get_waiter("stack_create_complete").wait(StackName=args.stack_name)

    managed = {
        resource["LogicalResourceId"]
        for resource in cloudformation.list_stack_resources(
            StackName=args.stack_name
        )["StackResourceSummaries"]
    }
    required = {"StagingBucket", "ContainerAssetsRepository"}
    if not required.issubset(managed):
        change_set_name = f"import-default-assets-{int(time.time())}"
        cloudformation.create_change_set(
            StackName=args.stack_name,
            ChangeSetName=change_set_name,
            ChangeSetType="IMPORT",
            Description="Import orphaned default CDK asset stores without deleting data",
            TemplateBody=json.dumps(import_template(account, args.region, args.qualifier)),
            ResourcesToImport=resources_to_import(account, args.region, args.qualifier),
        )
        cloudformation.get_waiter("change_set_create_complete").wait(
            StackName=args.stack_name,
            ChangeSetName=change_set_name,
        )
        cloudformation.execute_change_set(
            StackName=args.stack_name,
            ChangeSetName=change_set_name,
        )
        cloudformation.get_waiter("stack_import_complete").wait(StackName=args.stack_name)

    if args.complete_bootstrap:
        if not args.execution_policy_arn:
            raise SystemExit("--execution-policy-arn is required with --complete-bootstrap")
        complete_bootstrap(
            cloudformation,
            args.stack_name,
            args.qualifier,
            args.execution_policy_arn,
        )
    status = cloudformation.describe_stacks(StackName=args.stack_name)["Stacks"][0]["StackStatus"]
    print(json.dumps({
        "account": account,
        "region": args.region,
        "stack_name": args.stack_name,
        "stack_status": status,
        "qualifier": args.qualifier,
        "imported_resources": sorted(required),
        "bootstrap_completed": args.complete_bootstrap,
        "completion_command": None if args.complete_bootstrap else (
            "uv run --extra web python scripts/recover_shared_cdk_bootstrap.py "
            "--region us-east-1 --complete-bootstrap "
            "--execution-policy-arn \"$EXECUTION_POLICY_ARN\""
        ),
    }, indent=2))


if __name__ == "__main__":
    main()
