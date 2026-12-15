# Contributing Guidelines

Thank you for your interest in contributing. Bug reports, focused code changes, documentation corrections, and test improvements are welcome.

## Code of Conduct

Participation in this project is governed by the [Code of Conduct](CODE_OF_CONDUCT.md).

## Security issues

Follow [SECURITY.md](SECURITY.md) for potential vulnerabilities. Do not open a public issue for a security problem, and never include credentials, tokens, personal health information, or account-specific identifiers in a report.

## Issues and feature requests

Before opening an issue, search open and recently closed issues. Include:

- a minimal reproduction or clear sequence of steps;
- the commit or release being used;
- expected and actual behavior;
- relevant environment details with secrets and personal data removed; and
- logs reduced to the smallest useful excerpt.

Discuss substantial changes in an issue before investing in an implementation.

## Pull requests

1. Start from the latest `main` branch and keep the change focused.
2. Follow the existing theory and micro-theory terminology.
3. Keep account IDs, email addresses, resource names, credentials, and other deployment-specific values configurable.
4. Add or update tests for behavioral changes.
5. Update documentation when commands, configuration, costs, security controls, or user-visible behavior change.
6. Describe the security and cost effect of the change in the pull request.
7. Confirm that your contribution can be distributed under this repository's license and identify any third-party material.

For Python changes, use `uv`:

```bash
uv sync --extra web
uv run pytest
uv run ruff check src tests scripts
```

For CDK changes:

```bash
cd cdk
npm ci
npm run build
npm audit --omit=dev --audit-level=high
```

A CDK pull request should also include a successful synthesis using placeholders rather than real account values. Do not deploy from a pull request unless the deployment is explicitly authorized.

## Wikipedia-derived artifacts

Do not edit accepted Wikipedia source text or generated artifacts without preserving provenance. Follow the staged source-update, review, acceptance, and downstream rebuild process documented in the README. Keep each `data/sentences/<id>.source.json` file aligned with the accepted revision and hash. Changes to Wikipedia-derived artifacts remain subject to the attribution and share-alike terms described in [ATTRIBUTION.md](ATTRIBUTION.md).

## Medical safety

Do not describe an answer as clinical advice or as correct beyond what its proof trace establishes about the formal theory. Preserve the fixed medical warning, professional-review requirement, strict query boundary, visible support and measured quality limitations. Changes that affect medical interpretation should include targeted evaluations and a clear statement of what was and was not validated.

## Licensing

The project's original software and documentation are licensed under the [MIT No Attribution License](LICENSE). By submitting a contribution, you agree that it may be distributed under that license. Third-party material keeps its original license and attribution requirements.
