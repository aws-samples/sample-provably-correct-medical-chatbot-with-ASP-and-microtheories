"""Create isolated aspmed deployment roles and optionally activate them in CodeBuild.

Run once without ``--activate-project`` to create the managed CloudFormation execution policies and
dedicated CodeBuild role. Bootstrap the printed qualifier command, then run again with
``--activate-project`` to verify the bootstrap roles exist and switch the project. The previous
project role and log configuration are printed for rollback.
"""

from __future__ import annotations

import argparse
import json
import shlex
from pathlib import Path

try:
    import boto3
except ModuleNotFoundError as exc:  # pragma: no cover - depends on the caller's environment
    raise SystemExit(
        "boto3 is required; run this script with `uv run --extra web python`"
    ) from exc

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_POLICY_PATH = ROOT / "cdk" / "policies" / "aspmed-cloudformation-execution-policy.json"
IAM_MANAGED_POLICY_MAX_CHARS = 6_144


def split_policy_document(
    document: str,
    max_chars: int = IAM_MANAGED_POLICY_MAX_CHARS,
) -> list[str]:
    """Balance statements across managed policies, omitting non-semantic Sids to save quota."""
    policy = json.loads(document)
    source_statements = policy.pop("Statement")
    statements = [
        {key: value for key, value in statement.items() if key != "Sid"}
        for statement in source_statements
    ]
    if not statements:
        raise SystemExit("Execution policy contains no statements")

    def render(chunk: list[dict]) -> str:
        return json.dumps({**policy, "Statement": chunk}, separators=(",", ":"))

    if any(len(render([statement])) > max_chars for statement in statements):
        raise SystemExit(
            f"One execution-policy statement exceeds the {max_chars}-character IAM quota"
        )

    ordered = [
        statement
        for _, statement in sorted(
            enumerate(statements),
            key=lambda item: (-len(json.dumps(item[1], separators=(",", ":"))), item[0]),
        )
    ]
    chunk_count = max(1, (len(render(statements)) + max_chars - 1) // max_chars)
    while chunk_count <= len(statements):
        chunks: list[list[dict]] = [[] for _ in range(chunk_count)]
        for statement in ordered:
            target = min(range(chunk_count), key=lambda index: len(render(chunks[index])))
            chunks[target].append(statement)
        documents = [render(chunk) for chunk in chunks]
        if all(len(chunk) <= max_chars for chunk in documents):
            return documents
        chunk_count += 1
    raise SystemExit("Unable to split the execution policy within the IAM quota")


def bootstrap_role_arns(partition: str, account: str, region: str, qualifier: str) -> list[str]:
    return [
        f"arn:{partition}:iam::{account}:role/cdk-{qualifier}-{kind}-role-{account}-{region}"
        for kind in ("deploy", "file-publishing", "image-publishing", "lookup")
    ]


def codebuild_policy(
    partition: str,
    account: str,
    region: str,
    qualifier: str,
    repository: str,
    log_group: str,
) -> str:
    return json.dumps({
        "Version": "2012-10-17",
        "Statement": [
            {
                "Sid": "AssumeAspmedBootstrapRoles",
                "Effect": "Allow",
                "Action": "sts:AssumeRole",
                "Resource": bootstrap_role_arns(partition, account, region, qualifier),
            },
            {
                "Sid": "ReadAspmedSource",
                "Effect": "Allow",
                "Action": "codecommit:GitPull",
                "Resource": f"arn:{partition}:codecommit:{region}:{account}:{repository}",
            },
            {
                "Sid": "WriteAspmedBuildLogs",
                "Effect": "Allow",
                "Action": [
                    "logs:CreateLogGroup",
                    "logs:CreateLogStream",
                    "logs:PutLogEvents",
                ],
                "Resource": [
                    f"arn:{partition}:logs:{region}:{account}:log-group:{log_group}",
                    f"arn:{partition}:logs:{region}:{account}:log-group:{log_group}:*",
                ],
            },
        ],
    }, separators=(",", ":"))


def validate_execution_policy(client, document: str) -> list[dict]:
    findings = client.validate_policy(
        policyDocument=document,
        policyType="IDENTITY_POLICY",
    ).get("findings", [])
    errors = [finding for finding in findings if finding.get("findingType") == "ERROR"]
    if errors:
        raise SystemExit("Execution policy validation failed: " + json.dumps(errors))
    return findings


def upsert_managed_policy(iam, policy_name: str, document: str, partition: str, account: str) -> str:
    arn = f"arn:{partition}:iam::{account}:policy/{policy_name}"
    try:
        iam.get_policy(PolicyArn=arn)
    except iam.exceptions.NoSuchEntityException:
        return iam.create_policy(
            PolicyName=policy_name,
            Description="Service-scoped CloudFormation execution policy for aspmed",
            PolicyDocument=document,
        )["Policy"]["Arn"]

    versions = iam.list_policy_versions(PolicyArn=arn)["Versions"]
    if len(versions) >= 5:
        candidates = sorted(
            (version for version in versions if not version["IsDefaultVersion"]),
            key=lambda version: version["CreateDate"],
        )
        iam.delete_policy_version(PolicyArn=arn, VersionId=candidates[0]["VersionId"])
    iam.create_policy_version(PolicyArn=arn, PolicyDocument=document, SetAsDefault=True)
    return arn


def upsert_codebuild_role(
    iam,
    role_name: str,
    policy_name: str,
    policy_document: str,
) -> str:
    trust = json.dumps({
        "Version": "2012-10-17",
        "Statement": [{
            "Effect": "Allow",
            "Principal": {"Service": "codebuild.amazonaws.com"},
            "Action": "sts:AssumeRole",
        }],
    }, separators=(",", ":"))
    try:
        role = iam.get_role(RoleName=role_name)["Role"]
    except iam.exceptions.NoSuchEntityException:
        role = iam.create_role(
            RoleName=role_name,
            Description="Dedicated service role for the aspmed CodeBuild deployment",
            AssumeRolePolicyDocument=trust,
        )["Role"]
    else:
        iam.update_assume_role_policy(RoleName=role_name, PolicyDocument=trust)
    iam.put_role_policy(
        RoleName=role_name,
        PolicyName=policy_name,
        PolicyDocument=policy_document,
    )
    return role["Arn"]


def assert_bootstrap_roles(iam, arns: list[str]) -> None:
    for arn in arns:
        iam.get_role(RoleName=arn.rsplit("/", 1)[1])


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--project", default="aspmed-deploy")
    parser.add_argument("--repository", default="medical-knowledge-ASP-chatbot")
    parser.add_argument("--qualifier", default="aspmed")
    parser.add_argument("--toolkit-stack-name", default="AspmedCDKToolkit")
    parser.add_argument("--role-name", default="AspmedDeployServiceRole")
    parser.add_argument("--role-policy-name", default="AspmedDeployServicePolicy")
    parser.add_argument("--execution-policy-name", default="AspmedCloudFormationExecutionPolicy")
    parser.add_argument("--execution-policy", type=Path, default=DEFAULT_POLICY_PATH)
    parser.add_argument("--log-group", default="/aws/codebuild/aspmed-deploy")
    parser.add_argument("--log-stream", default="build")
    parser.add_argument("--activate-project", action="store_true")
    parser.add_argument("--region", default="us-east-1")
    parser.add_argument("--profile")
    args = parser.parse_args()

    session = boto3.Session(profile_name=args.profile, region_name=args.region)
    identity = session.client("sts").get_caller_identity()
    account = identity["Account"]
    partition = identity["Arn"].split(":", 2)[1]
    iam = session.client("iam")

    execution_document = args.execution_policy.read_text(encoding="utf-8")
    execution_documents = split_policy_document(execution_document)
    validation_findings = [
        finding
        for document in execution_documents
        for finding in validate_execution_policy(session.client("accessanalyzer"), document)
    ]
    execution_policy_arns = [
        upsert_managed_policy(
            iam,
            args.execution_policy_name if index == 1 else f"{args.execution_policy_name}-{index}",
            document,
            partition,
            account,
        )
        for index, document in enumerate(execution_documents, start=1)
    ]
    role_arn = upsert_codebuild_role(
        iam,
        args.role_name,
        args.role_policy_name,
        codebuild_policy(
            partition,
            account,
            args.region,
            args.qualifier,
            args.repository,
            args.log_group,
        ),
    )

    bootstrap_roles = bootstrap_role_arns(partition, account, args.region, args.qualifier)
    previous = None
    if args.activate_project:
        assert_bootstrap_roles(iam, bootstrap_roles)
        codebuild = session.client("codebuild")
        projects = codebuild.batch_get_projects(names=[args.project]).get("projects", [])
        if len(projects) != 1:
            raise SystemExit(f"CodeBuild project not found: {args.project}")
        previous = {
            "service_role": projects[0]["serviceRole"],
            "logs_config": projects[0].get("logsConfig"),
        }
        codebuild.update_project(
            name=args.project,
            serviceRole=role_arn,
            logsConfig={
                "cloudWatchLogs": {
                    "status": "ENABLED",
                    "groupName": args.log_group,
                    "streamName": args.log_stream,
                },
            },
        )

    bootstrap_parts = [
        "cd cdk && npx cdk bootstrap",
        f"aws://{account}/{args.region}",
        "--toolkit-stack-name",
        shlex.quote(args.toolkit_stack_name),
        "--qualifier",
        shlex.quote(args.qualifier),
    ]
    for arn in execution_policy_arns:
        bootstrap_parts.extend(["--cloudformation-execution-policies", shlex.quote(arn)])
    if args.profile:
        bootstrap_parts.extend(["--profile", shlex.quote(args.profile)])

    print(json.dumps({
        "account": account,
        "region": args.region,
        "qualifier": args.qualifier,
        "toolkit_stack_name": args.toolkit_stack_name,
        "execution_policy_arns": execution_policy_arns,
        "execution_policy_validation_findings": validation_findings,
        "codebuild_role_arn": role_arn,
        "bootstrap_role_arns": bootstrap_roles,
        "project_activated": args.activate_project,
        "previous_project_configuration": previous,
        "bootstrap_command": " ".join(bootstrap_parts),
    }, indent=2))


if __name__ == "__main__":
    main()
