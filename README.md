# Shared GitHub configuration

GitHub uses these [account defaults](https://docs.github.com/en/communities/setting-up-your-project-for-healthy-contributions/creating-a-default-community-health-file)
in public and private repositories without a local override. Edit the
[contribution guide](CONTRIBUTING.md), [code of conduct](CODE_OF_CONDUCT.md),
[security policy](SECURITY.md), [issue forms](.github/ISSUE_TEMPLATE) and
[PR template](.github/pull_request_template.md) here. A local issue form or
configuration replaces the whole shared set. Keep the `bug` and `enhancement`
labels in each repository, and keep project instructions and licenses local.

## Shared automation

- [Quality Gate](.github/actions/quality-gate/action.yml) checks the results
  of every job listed in the caller's `needs`. Keep the job named `Quality Gate`,
  run it with `if: always()`, and pass `${{ toJSON(needs) }}` as `results`.
  Follow the [local example](.github/workflows/ci.yml). Other repositories
  call the pinned action directly without checking out their own code for this job.
- [PR checks](.github/workflows/pr-checks.yml) validates titles, checks
  workflows, reviews new dependencies and validates the caller's root
  `.renovate.json`. Dependency extraction runs offline against the committed
  tree, without a GitHub token or access to the Docker socket. Call it from a pull request
  workflow on open, synchronize, reopen and edit. Keep a local Quality Gate
  that requires the shared job and project tests to succeed.
- [Task setup](.github/actions/setup-task/action.yml) installs Task for CI.
- [Cosign setup](.github/actions/setup-cosign/action.yml) pins the installer
  and the Cosign release for both signing and verification. The caller owns
  signing permissions and the expected identity, issuer and source commit.
- [Release attestations](.github/actions/attest-release/action.yml) records
  build provenance and the source dependency inventory for every file in a
  verified SHA-256 manifest. Use unique, flat artifact names next to the
  manifest, lowercase hashes and two spaces before each name. The action
  rechecks the files before producing attestations. Call it only in a trusted release job after
  validating the artifacts. It needs contents read, attestations write and
  id-token write. The caller handles publishing and signature verification.

Pin external calls to the full reviewed commit with a trailing `# master`
for Renovate. Keep the workflow and actions on the same revision. Revert
the caller’s pin to roll back. Never pass inherited secrets.

## Code scanning

Each public repository uses [GitHub-managed CodeQL](https://docs.github.com/en/code-security/concepts/code-scanning/setup-types).
This repository scans Actions. The [OpenTofu checks](https://github.com/edgard/home-ops/blob/master/terraform/github/policies.tf)
verify the minimum language set for each repository. Keep the CodeQL merge rule
separate from Quality Gate. GitHub automatically scans same-repository pull
requests targeting the default branch. For contributions from forks, check
the available scan results before merging.

## Development

Install Task, actionlint, ShellCheck, jq and zizmor. Run
`task setup` to check prerequisites and `task check` for `task lint` and
`task test`. The offline tests exercise the gate with successful, failed,
cancelled, skipped and malformed results and verify release inputs using
temporary files. CI checks the installed Task and Cosign versions.
Review the effect on each caller and test the pinned update
in a pull request before merging it there.
