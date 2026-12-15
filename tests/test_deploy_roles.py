import importlib.util
import json
import re
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / "scripts" / "configure_aspmed_deploy_roles.py"
SPEC = importlib.util.spec_from_file_location("configure_aspmed_deploy_roles", SCRIPT)
assert SPEC and SPEC.loader
MODULE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(MODULE)

bootstrap_role_arns = MODULE.bootstrap_role_arns
codebuild_policy = MODULE.codebuild_policy
split_policy_document = MODULE.split_policy_document
validate_execution_policy = MODULE.validate_execution_policy


class FakeAccessAnalyzer:
    def __init__(self, findings):
        self.findings = findings

    def validate_policy(self, **kwargs):
        assert kwargs["policyType"] == "IDENTITY_POLICY"
        return {"findings": self.findings}


def test_execution_policy_validation_rejects_errors():
    warning = {"findingType": "SECURITY_WARNING", "issueCode": "WILDCARD_USAGE_TOO_PERMISSIVE"}
    assert validate_execution_policy(FakeAccessAnalyzer([warning]), "{}") == [warning]
    with pytest.raises(SystemExit, match="validation failed"):
        validate_execution_policy(
            FakeAccessAnalyzer([{"findingType": "ERROR", "issueCode": "INVALID_ACTION"}]),
            "{}",
        )


def test_execution_policy_is_service_scoped_and_not_administrator():
    policy = json.loads((
        ROOT / "cdk" / "policies" / "aspmed-cloudformation-execution-policy.json"
    ).read_text())
    actions = [action for statement in policy["Statement"] for action in (
        statement["Action"] if isinstance(statement["Action"], list) else [statement["Action"]]
    )]
    assert "*" not in actions
    assert all(not action.endswith(":*") for action in actions)
    assert "AdministratorAccess" not in json.dumps(policy)
    assert {action.split(":", 1)[0] for action in actions} == {
        "budgets", "cloudfront", "cloudwatch", "cognito-idp",
        "dynamodb", "ec2", "ecs", "elasticloadbalancing", "iam", "lambda", "logs",
        "s3", "secretsmanager", "sns", "ssm", "states", "wafv2",
    }
    role_statement = next(s for s in policy["Statement"] if s["Sid"] == "ManageAspmedStackRoles")
    assert role_statement["Resource"] == "arn:aws:iam::*:role/AspmedStack-*"
    table_statement = next(s for s in policy["Statement"] if s["Sid"] == "ManageAspmedUsageTable")
    assert table_statement["Resource"] == "arn:aws:dynamodb:us-east-1:*:table/AspmedStack-*"
    asset_statement = next(s for s in policy["Statement"] if s["Sid"] == "ReadBootstrapFileAssets")
    assert asset_statement["Resource"] == [
        "arn:aws:s3:::cdk-aspmed-assets-*/*",
        "arn:aws:s3:::cdk-hnb659fds-assets-*/*",
    ]


def test_execution_policy_splits_within_iam_managed_policy_quota():
    policy_text = (
        ROOT / "cdk" / "policies" / "aspmed-cloudformation-execution-policy.json"
    ).read_text()
    original = json.loads(policy_text)
    chunks = split_policy_document(policy_text)

    assert len(chunks) == 2
    assert all(len(chunk) <= 6_144 for chunk in chunks)
    rebuilt = [
        statement
        for chunk in chunks
        for statement in json.loads(chunk)["Statement"]
    ]
    expected = [
        {key: value for key, value in statement.items() if key != "Sid"}
        for statement in original["Statement"]
    ]
    assert len(rebuilt) == len(expected)
    assert sorted(json.dumps(statement, sort_keys=True) for statement in rebuilt) == sorted(
        json.dumps(statement, sort_keys=True) for statement in expected
    )
    assert all("Sid" not in statement for statement in rebuilt)


def test_bootstrap_roles_use_isolated_qualifier():
    assert bootstrap_role_arns("aws", "123456789012", "us-east-1", "aspmed") == [
        "arn:aws:iam::123456789012:role/cdk-aspmed-deploy-role-123456789012-us-east-1",
        "arn:aws:iam::123456789012:role/cdk-aspmed-file-publishing-role-123456789012-us-east-1",
        "arn:aws:iam::123456789012:role/cdk-aspmed-image-publishing-role-123456789012-us-east-1",
        "arn:aws:iam::123456789012:role/cdk-aspmed-lookup-role-123456789012-us-east-1",
    ]


def test_private_origin_uses_http_without_certificate_dependency():
    stack = (ROOT / "cdk" / "lib" / "aspmed-stack.ts").read_text()
    app = (ROOT / "cdk" / "bin" / "aspmed.ts").read_text()
    buildspec = (ROOT / "cdk" / "buildspec.deploy.yml").read_text()

    assert "listenerPort: 80" in stack
    assert "ApplicationProtocol.HTTP" in stack
    assert "OriginProtocolPolicy.HTTP_ONLY" in stack
    assert "httpPort: 80" in stack
    assert "ec2.Port.tcp(80)" in stack
    assert "ec2.Port.tcp(443)" not in stack
    assert "OriginProtocolPolicy.HTTPS_ONLY" not in stack
    assert "aws-certificatemanager" not in stack
    assert "ASPMED_ORIGIN_" not in app
    assert "ASPMED_ORIGIN_" not in buildspec


def test_stack_has_no_bedrock_guardrail_resources_or_permissions():
    stack = (ROOT / "cdk" / "lib" / "aspmed-stack.ts").read_text()
    execution_policy = (
        ROOT / "cdk" / "policies" / "aspmed-cloudformation-execution-policy.json"
    ).read_text()

    assert "CfnGuardrail" not in stack
    assert "ASPMED_BEDROCK_GUARDRAIL" not in stack
    assert "bedrock:ApplyGuardrail" not in stack
    assert "CreateGuardrail" not in execution_policy
    assert "ManageTaggedAspmedGuardrail" not in execution_policy


def test_ecr_high_finding_allowlist_is_exact():
    stack = (ROOT / "cdk" / "lib" / "aspmed-stack.ts").read_text()
    block = stack.split(
        "const ALLOWED_HIGH_IMAGE_FINDINGS: Record<string, string> = {", 1
    )[1].split("};", 1)[0]

    assert dict(re.findall(r"'([^']+)': '([^']+)'", block)) == {
        "CVE-2026-148636": "perl",
        "CVE-2026-76642": "util-linux",
        "CVE-2026-78408": "util-linux",
        "CVE-2026-78409": "util-linux",
        "CVE-2026-78410": "util-linux",
    }


def test_dedicated_codebuild_policy_has_only_required_resources():
    policy = json.loads(codebuild_policy(
        "aws",
        "123456789012",
        "us-east-1",
        "aspmed",
        "medical-knowledge-ASP-chatbot",
        "/aws/codebuild/aspmed-deploy",
    ))
    statements = {statement["Sid"]: statement for statement in policy["Statement"]}
    assert statements["ReadAspmedSource"]["Resource"] == (
        "arn:aws:codecommit:us-east-1:123456789012:medical-knowledge-ASP-chatbot"
    )
    assert statements["ReadAspmedSource"]["Action"] == "codecommit:GitPull"
    assert all("cdk-aspmed-" in arn for arn in statements["AssumeAspmedBootstrapRoles"]["Resource"])
    assert statements["WriteAspmedBuildLogs"]["Resource"] == [
        "arn:aws:logs:us-east-1:123456789012:log-group:/aws/codebuild/aspmed-deploy",
        "arn:aws:logs:us-east-1:123456789012:log-group:/aws/codebuild/aspmed-deploy:*",
    ]


def test_execution_policy_scopes_writes_by_arn_or_condition():
    policy = json.loads((
        ROOT / "cdk" / "policies" / "aspmed-cloudformation-execution-policy.json"
    ).read_text())
    statements = {statement["Sid"]: statement for statement in policy["Statement"]}

    assert "ManageAspmedGlobalResources" not in statements
    assert "ManageAspmedRegionalResources" not in statements
    assert statements["ManageAspmedBudget"]["Resource"] == (
        "arn:aws:budgets::*:budget/AspmedStack-*"
    )
    assert statements["ManageAspmedWebAcl"]["Resource"] == [
        "arn:aws:wafv2:us-east-1:*:global/managedruleset/*/*",
        "arn:aws:wafv2:us-east-1:*:global/webacl/AspmedStack-*/*",
        "arn:aws:wafv2:us-east-1:*:global/webacl/WebAcl-*/*",
    ]
    assert statements["ManageAspmedLoadBalancers"]["Resource"] == [
        "arn:aws:elasticloadbalancing:us-east-1:*:loadbalancer/app/Aspmed-*/*",
        "arn:aws:elasticloadbalancing:us-east-1:*:listener/app/Aspmed-*/*/*",
        "arn:aws:elasticloadbalancing:us-east-1:*:listener-rule/app/Aspmed-*/*/*/*",
        "arn:aws:elasticloadbalancing:us-east-1:*:targetgroup/Aspmed-*/*",
    ]
    assert "arn:aws:ecs:us-east-1:*:task-definition/AspmedStack*:*" in (
        statements["ManageAspmedEcsResources"]["Resource"]
    )
    assert statements["CreateTaggedAspmedCloudFrontResources"]["Condition"] == {
        "StringEquals": {"aws:RequestTag/Application": "aspmed"}
    }
    assert statements["ManageTaggedAspmedCloudFrontResources"]["Condition"] == {
        "StringEquals": {"aws:ResourceTag/Application": "aspmed"}
    }
    assert statements["RestoreAspmedNetworkApplicationTag"] == {
        "Sid": "RestoreAspmedNetworkApplicationTag",
        "Effect": "Allow",
        "Action": "ec2:CreateTags",
        "Resource": "*",
        "Condition": {
            "ForAllValues:StringEquals": {"aws:TagKeys": ["Application"]},
            "StringEquals": {
                "aws:RequestTag/Application": "aspmed",
                "ec2:Region": "us-east-1",
            },
        },
    }
    assert statements["RollbackAspmedNetworkApplicationTag"] == {
        "Sid": "RollbackAspmedNetworkApplicationTag",
        "Effect": "Allow",
        "Action": "ec2:DeleteTags",
        "Resource": "*",
        "Condition": {
            "ForAllValues:StringEquals": {"aws:TagKeys": ["Application"]},
            "StringEquals": {"ec2:Region": "us-east-1"},
        },
    }
    assert "ec2:DeleteTags" not in statements["ManageTaggedAspmedNetworkResources"]["Action"]

    wildcard_statements = [
        statement for statement in policy["Statement"] if statement["Resource"] == "*"
    ]
    assert wildcard_statements
    unconditioned = {
        statement["Sid"]: statement
        for statement in wildcard_statements
        if "Condition" not in statement
    }
    assert set(unconditioned) == {
        "CreateAndListAspmedResponseHeadersPolicies",
        "DiscoverAspmedCloudFrontResources",
    }
    assert unconditioned["CreateAndListAspmedResponseHeadersPolicies"]["Action"] == [
        "cloudfront:CreateResponseHeadersPolicy",
        "cloudfront:ListResponseHeadersPolicies",
    ]
    assert unconditioned["DiscoverAspmedCloudFrontResources"]["Action"] == [
        "cloudfront:ListDistributionsByVpcOriginId",
        "cloudfront:ListVpcOrigins",
    ]
    assert all(
        "Condition" in statement
        for statement in wildcard_statements
        if statement["Sid"] not in unconditioned
    )


def test_execution_policy_includes_cloudfront_headers_and_budget_tags():
    policy = json.loads((
        ROOT / "cdk" / "policies" / "aspmed-cloudformation-execution-policy.json"
    ).read_text())
    statements = {statement["Sid"]: statement for statement in policy["Statement"]}

    assert statements["ManageAspmedResponseHeadersPolicies"]["Resource"] == (
        "arn:aws:cloudfront::*:response-headers-policy/*"
    )
    assert set(statements["ManageAspmedResponseHeadersPolicies"]["Action"]) == {
        "cloudfront:DeleteResponseHeadersPolicy",
        "cloudfront:GetResponseHeadersPolicy",
        "cloudfront:UpdateResponseHeadersPolicy",
    }
    assert {"budgets:TagResource", "budgets:UntagResource"} <= set(
        statements["ManageAspmedBudget"]["Action"]
    )


def test_execution_policy_covers_operational_telemetry_resources():
    policy = json.loads((
        ROOT / "cdk" / "policies" / "aspmed-cloudformation-execution-policy.json"
    ).read_text())
    statements = {statement["Sid"]: statement for statement in policy["Statement"]}
    actions = {
        action for statement in policy["Statement"]
        for action in (
            statement["Action"] if isinstance(statement["Action"], list)
            else [statement["Action"]]
        )
    }
    assert {
        "ec2:CreateFlowLogs",
        "ec2:DeleteFlowLogs",
        "ecs:UpdateCluster",
        "ecs:UpdateClusterSettings",
        "dynamodb:DescribeContinuousBackups",
        "dynamodb:UpdateContinuousBackups",
        "lambda:InvokeFunction",
    } <= actions
    assert statements["ManageAspmedAccessLogsBucket"]["Resource"] == (
        "arn:aws:s3:::aspmed-access-logs-*"
    )
    assert "s3:CreateBucket" in statements["ManageAspmedAccessLogsBucket"]["Action"]
    assert "s3:PutBucketPolicy" in statements["ManageAspmedAccessLogsBucket"]["Action"]
