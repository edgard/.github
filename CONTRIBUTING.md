# Contributing

Use the affected project's issue forms for bugs and feature requests.
Follow the [code of conduct](CODE_OF_CONDUCT.md) and report vulnerabilities privately
under the affected project's security policy.

## Open a pull request

Use a [Conventional Commit](https://www.conventionalcommits.org/) title such as
`fix(api): handle missing inputs` or `docs: explain setup`. The title becomes the
squash commit subject. Choose `build`, `chore`, `ci`, `docs`, `feat`, `fix`, `perf`,
`refactor`, `revert`, `style` or `test`. A scope is optional. Put `!` before
the colon for a breaking change. CI checks the title again after edits.

Work on a branch based on `master`. Keep the change focused, explain why
it helps and link any related issue. Open the PR against `master`. In the PR
template, record what you tested and any checks you could not run.

Before merging, update the branch, resolve conversations and wait for the
required checks. Review the project’s contribution guide for local tests and
deployment requirements.

## Check workflows

Run `actionlint -shellcheck shellcheck` and
`zizmor --offline --min-severity medium .github` in the project root.
The [shared workflow](.github/workflows/pr-checks.yml) also runs Dependency
Review. Its checkouts use read-only repository access. Do not pass secrets.

For changes here, install Task, actionlint, ShellCheck and zizmor. Run
`task setup` to check prerequisites and `task check` for `task lint` and
`task test`. The tests use temporary artifacts without credentials or network
access. CI installs Task through the local action before running those tests.
Review the effect on each caller and test the pinned update
in a pull request before merging it there.
