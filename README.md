# Shared GitHub configuration

This repository supplies default community files for projects that have no
local equivalent. Local issue forms, security policies and contributor
instructions take precedence.

- [PR checks](.github/workflows/pr-checks.yml) validates titles, checks
  workflows and reviews new dependencies. Call it from a pull request
  workflow on open, synchronize, reopen and edit. Keep a local Quality Gate
  that requires the shared job and project tests to succeed.
- [Task setup](.github/actions/setup-task/action.yml) installs Task for CI.
- [Release attestations](.github/actions/attest-release/action.yml) records
  build provenance and the source dependency inventory for every file in a
  verified SHA-256 manifest. Call it only in a trusted release job after
  validating the artifacts. It needs contents read, attestations write and
  id-token write. The caller handles publishing and signature verification.

Pin external calls to the full reviewed commit with a trailing `# master`
for Renovate. Keep the workflow and actions on the same revision. Revert
the caller’s pin to roll back. Never pass inherited secrets.
