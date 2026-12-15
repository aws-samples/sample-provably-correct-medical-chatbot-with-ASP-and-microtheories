import importlib.util
import json
from pathlib import Path

SCRIPT = Path(__file__).resolve().parents[1] / "scripts" / "configure_codecommit_approval.py"
SPEC = importlib.util.spec_from_file_location("configure_codecommit_approval", SCRIPT)
assert SPEC and SPEC.loader
MODULE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(MODULE)

DIRECT_MAIN_ACTIONS = MODULE.DIRECT_MAIN_ACTIONS
configure_approval = MODULE.configure_approval
configure_iam_denies = MODULE.configure_iam_denies
direct_main_deny_policy = MODULE.direct_main_deny_policy
template_content = MODULE.template_content


class MissingTemplate(Exception):
    pass


class FakeCodeCommit:
    class exceptions:
        ApprovalRuleTemplateDoesNotExistException = MissingTemplate

    def __init__(self, *, exists=False, associated=False):
        self.exists = exists
        self.associated = associated
        self.calls = []

    def get_approval_rule_template(self, **kwargs):
        self.calls.append(("get", kwargs))
        if not self.exists:
            raise MissingTemplate
        return {}

    def create_approval_rule_template(self, **kwargs):
        self.calls.append(("create", kwargs))

    def update_approval_rule_template_content(self, **kwargs):
        self.calls.append(("update", kwargs))

    def list_associated_approval_rule_templates_for_repository(self, **kwargs):
        self.calls.append(("list", kwargs))
        return {"approvalRuleTemplateNames": ["rule"] if self.associated else []}

    def associate_approval_rule_template_with_repository(self, **kwargs):
        self.calls.append(("associate", kwargs))


class FakeIam:
    def __init__(self):
        self.roles = []
        self.users = []

    def put_role_policy(self, **kwargs):
        self.roles.append(kwargs)

    def put_user_policy(self, **kwargs):
        self.users.append(kwargs)


def test_approval_template_requires_one_named_approver_for_main():
    content = json.loads(template_content("arn:aws:iam::123456789012:role/Reviewer"))
    assert content["DestinationReferences"] == ["refs/heads/main"]
    assert content["Statements"] == [{
        "Type": "Approvers",
        "NumberOfApprovalsNeeded": 1,
        "ApprovalPoolMembers": ["arn:aws:iam::123456789012:role/Reviewer"],
    }]


def test_direct_main_deny_keeps_pull_request_merge_available():
    policy = json.loads(direct_main_deny_policy("arn:aws:codecommit:us-east-1:123:repo"))
    statement = policy["Statement"][0]
    assert statement["Effect"] == "Deny"
    assert statement["Action"] == DIRECT_MAIN_ACTIONS
    assert all("MergePullRequest" not in action for action in statement["Action"])
    assert statement["Condition"] == {
        "StringEqualsIfExists": {"codecommit:References": ["refs/heads/main"]},
        "Null": {"codecommit:References": "false"},
    }


def test_configure_approval_creates_and_associates_missing_template():
    client = FakeCodeCommit()
    configure_approval(client, "repo", "rule", "arn:aws:iam::123:role/Reviewer")
    operations = [name for name, _ in client.calls]
    assert operations == ["get", "create", "list", "associate"]


def test_configure_approval_updates_existing_associated_template():
    client = FakeCodeCommit(exists=True, associated=True)
    configure_approval(client, "repo", "rule", "arn:aws:iam::123:role/Reviewer")
    operations = [name for name, _ in client.calls]
    assert operations == ["get", "update", "list"]


def test_configure_iam_denies_named_roles_and_users():
    client = FakeIam()
    configure_iam_denies(
        client,
        "arn:aws:codecommit:us-east-1:123:repo",
        "deny-main",
        ["DeveloperRole"],
        ["DeveloperUser"],
    )
    assert client.roles[0]["RoleName"] == "DeveloperRole"
    assert client.users[0]["UserName"] == "DeveloperUser"
    assert json.loads(client.roles[0]["PolicyDocument"]) == json.loads(
        client.users[0]["PolicyDocument"])
