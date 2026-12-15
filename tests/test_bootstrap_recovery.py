import importlib.util
from pathlib import Path
from types import SimpleNamespace

import pytest

ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / "scripts" / "recover_shared_cdk_bootstrap.py"
SPEC = importlib.util.spec_from_file_location("recover_shared_cdk_bootstrap", SCRIPT)
assert SPEC and SPEC.loader
MODULE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(MODULE)

_bootstrap_inputs = MODULE._bootstrap_inputs
import_template = MODULE.import_template
minimal_template = MODULE.minimal_template
patched_bootstrap_template = MODULE.patched_bootstrap_template
resources_to_import = MODULE.resources_to_import


def test_patched_bootstrap_template_removes_obsolete_bucket_acl(monkeypatch):
    template = "Resources:\n  StagingBucket:\n    Properties:\n      AccessControl: Private\n"
    monkeypatch.setattr(MODULE.shutil, "which", lambda name: "/usr/bin/npx")
    monkeypatch.setattr(
        MODULE.subprocess,
        "run",
        lambda *args, **kwargs: SimpleNamespace(stdout=template),
    )
    policy = "arn:aws:iam::123456789012:policy/SharedCdkExecution"
    patched = patched_bootstrap_template("hnb659fds", policy)
    assert "AccessControl" not in patched
    with pytest.raises(SystemExit, match="ACL line was not unique"):
        monkeypatch.setattr(
            MODULE.subprocess,
            "run",
            lambda *args, **kwargs: SimpleNamespace(stdout="Resources: {}\n"),
        )
        patched_bootstrap_template("hnb659fds", policy)


def test_bootstrap_inputs_reject_untrusted_or_administrator_policy_values(monkeypatch):
    monkeypatch.setattr(MODULE.shutil, "which", lambda name: "/usr/bin/npx")
    policy = "arn:aws:iam::123456789012:policy/SharedCdkExecution"
    assert _bootstrap_inputs("hnb659fds", policy) == ("hnb659fds", policy)
    with pytest.raises(ValueError, match="qualifier"):
        _bootstrap_inputs("bad;command", policy)
    with pytest.raises(ValueError, match="account-scoped"):
        _bootstrap_inputs("hnb659fds", "arn:aws:iam::aws:policy/AdministratorAccess")


def test_recovery_shell_owns_only_bootstrap_version():
    resources = minimal_template("hnb659fds")["Resources"]
    assert list(resources) == ["CdkBootstrapVersion"]
    assert resources["CdkBootstrapVersion"]["Properties"]["Name"] == (
        "/cdk-bootstrap/hnb659fds/version"
    )


def test_import_template_retains_existing_asset_stores():
    resources = import_template("123456789012", "us-east-1", "hnb659fds")["Resources"]
    bucket = resources["StagingBucket"]
    repository = resources["ContainerAssetsRepository"]
    assert bucket["DeletionPolicy"] == bucket["UpdateReplacePolicy"] == "Retain"
    assert repository["DeletionPolicy"] == repository["UpdateReplacePolicy"] == "Retain"
    assert bucket["Properties"]["BucketName"] == (
        "cdk-hnb659fds-assets-123456789012-us-east-1"
    )
    assert repository["Properties"]["RepositoryName"] == (
        "cdk-hnb659fds-container-assets-123456789012-us-east-1"
    )


def test_import_identifiers_match_template_physical_names():
    identifiers = resources_to_import("123456789012", "us-east-1", "hnb659fds")
    assert identifiers == [
        {
            "ResourceType": "AWS::S3::Bucket",
            "LogicalResourceId": "StagingBucket",
            "ResourceIdentifier": {
                "BucketName": "cdk-hnb659fds-assets-123456789012-us-east-1",
            },
        },
        {
            "ResourceType": "AWS::ECR::Repository",
            "LogicalResourceId": "ContainerAssetsRepository",
            "ResourceIdentifier": {
                "RepositoryName": (
                    "cdk-hnb659fds-container-assets-123456789012-us-east-1"
                ),
            },
        },
    ]
