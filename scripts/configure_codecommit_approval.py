"""Require reviewed pull requests and deny direct updates to CodeCommit main.

The approval rule requires one named IAM/SSO approver. Optional inline IAM denies prevent selected
human roles or users from changing ``main`` directly while still allowing them to approve and merge
a pull request. Run this with an administrative profile that can manage CodeCommit approval-rule
templates and the named IAM principals.
"""

from __future__ import annotations

import argparse
import json

try:
    import boto3
except ModuleNotFoundError as exc:  # pragma: no cover - depends on the caller's environment
    raise SystemExit(
        "boto3 is required; run this script with `uv run --extra web python`"
    ) from exc

DIRECT_MAIN_ACTIONS = [
    "codecommit:GitPush",
    "codecommit:CreateCommit",
    "codecommit:DeleteBranch",
    "codecommit:DeleteFile",
    "codecommit:PutFile",
    "codecommit:MergeBranchesByFastForward",
    "codecommit:MergeBranchesBySquash",
    "codecommit:MergeBranchesByThreeWay",
]


def template_content(approver_arn: str) -> str:
    return json.dumps({
        "Version": "2018-11-08",
        "DestinationReferences": ["refs/heads/main"],
        "Statements": [{
            "Type": "Approvers",
            "NumberOfApprovalsNeeded": 1,
            "ApprovalPoolMembers": [approver_arn],
        }],
    }, separators=(",", ":"))


def direct_main_deny_policy(repository_arn: str) -> str:
    """An inline deny that blocks direct updates but permits pull-request merge APIs."""
    return json.dumps({
        "Version": "2012-10-17",
        "Statement": [{
            "Sid": "DenyDirectMainChanges",
            "Effect": "Deny",
            "Action": DIRECT_MAIN_ACTIONS,
            "Resource": repository_arn,
            "Condition": {
                "StringEqualsIfExists": {"codecommit:References": ["refs/heads/main"]},
                "Null": {"codecommit:References": "false"},
            },
        }],
    }, separators=(",", ":"))


def configure_approval(client, repository: str, name: str, approver_arn: str) -> None:
    content = template_content(approver_arn)
    try:
        client.get_approval_rule_template(approvalRuleTemplateName=name)
    except client.exceptions.ApprovalRuleTemplateDoesNotExistException:
        client.create_approval_rule_template(
            approvalRuleTemplateName=name,
            approvalRuleTemplateDescription=f"One approval before merging to {repository} main",
            approvalRuleTemplateContent=content,
        )
    else:
        client.update_approval_rule_template_content(
            approvalRuleTemplateName=name,
            newRuleContent=content,
        )
    associated = client.list_associated_approval_rule_templates_for_repository(
        repositoryName=repository).get("approvalRuleTemplateNames", [])
    if name not in associated:
        client.associate_approval_rule_template_with_repository(
            approvalRuleTemplateName=name,
            repositoryName=repository,
        )


def configure_iam_denies(
    client,
    repository_arn: str,
    policy_name: str,
    role_names: list[str],
    user_names: list[str],
) -> None:
    policy = direct_main_deny_policy(repository_arn)
    for role_name in role_names:
        client.put_role_policy(
            RoleName=role_name,
            PolicyName=policy_name,
            PolicyDocument=policy,
        )
    for user_name in user_names:
        client.put_user_policy(
            UserName=user_name,
            PolicyName=policy_name,
            PolicyDocument=policy,
        )


def repository_arn(session: boto3.Session, repository: str, region: str) -> str:
    caller = session.client("sts").get_caller_identity()
    partition = caller["Arn"].split(":", 2)[1]
    return f"arn:{partition}:codecommit:{region}:{caller['Account']}:{repository}"


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repository", default="medical-knowledge-ASP-chatbot")
    parser.add_argument("--template-name", default="aspmed-main-review")
    parser.add_argument("--approver-arn", required=True,
                        help="IAM or STS approver ARN accepted by CodeCommit")
    parser.add_argument("--protect-role", action="append", default=[], metavar="ROLE_NAME",
                        help="IAM role to deny direct main updates; repeat for several roles")
    parser.add_argument("--protect-user", action="append", default=[], metavar="USER_NAME",
                        help="IAM user to deny direct main updates; repeat for several users")
    parser.add_argument("--deny-policy-name", default="aspmed-deny-direct-main")
    parser.add_argument("--region", default="us-east-1")
    parser.add_argument("--profile")
    args = parser.parse_args()

    session = boto3.Session(profile_name=args.profile, region_name=args.region)
    repo_arn = repository_arn(session, args.repository, args.region)
    configure_approval(
        session.client("codecommit"),
        args.repository,
        args.template_name,
        args.approver_arn,
    )
    configure_iam_denies(
        session.client("iam"),
        repo_arn,
        args.deny_policy_name,
        args.protect_role,
        args.protect_user,
    )
    print(json.dumps({
        "repository": args.repository,
        "repository_arn": repo_arn,
        "approval_template": args.template_name,
        "protected_roles": args.protect_role,
        "protected_users": args.protect_user,
    }, indent=2))


if __name__ == "__main__":
    main()
