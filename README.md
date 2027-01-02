# Shared GitHub configuration

Community guidelines and GitHub Actions for [edgard’s repositories](https://github.com/edgard?tab=repositories).

## Community files

[Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Security policy](SECURITY.md) · [Issue forms](.github/ISSUE_TEMPLATE) · [Pull request template](.github/pull_request_template.md)

GitHub uses these [defaults](https://docs.github.com/en/communities/setting-up-your-project-for-healthy-contributions/creating-a-default-community-health-file)
when a repository has no local override. A local issue template directory
replaces the whole set of forms. The shared forms use the `bug` and
`enhancement` labels. Each project keeps its own README and license.

## Shared automation

| Component | Purpose |
| --- | --- |
| [PR checks](.github/workflows/pr-checks.yml) | Check the PR title, workflow files, dependency changes and the project's `.renovate.json`. |
| [Quality Gate](.github/actions/quality-gate/action.yml) | Require every job in `needs` to succeed. |
| [Set up Task](.github/actions/setup-task/action.yml) | Install the Task CLI. |
| [Set up Cosign](.github/actions/setup-cosign/action.yml) | Install Cosign for signing or verification. |
| [Attest release](.github/actions/attest-release/action.yml) | Check the SHA-256 manifest and attest build provenance and source dependencies. |

Follow the [PR workflow](.github/workflows/ci.yml) for triggers and job
dependencies. Keep CodeQL separate from Quality Gate. In other repositories,
pin all calls to the same reviewed commit SHA with a trailing `# master`
for Renovate. Never inherit secrets.

Run attestations only in a trusted release job with `contents: read`,
`attestations: write` and `id-token: write`. The caller verifies signatures
and publishes the release.

## Development

Install [Task](https://taskfile.dev/installation/), actionlint, ShellCheck,
zizmor and jq. Run `task setup` to check prerequisites and `task check` to
lint workflows and test the actions offline. Test changes in each consumer's
PR before updating its pins.

[Report a vulnerability privately](https://github.com/edgard/.github/security/advisories/new)
