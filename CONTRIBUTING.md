# Contributing

Read the project's README for setup, testing and deployment instructions.
Search existing issues before opening a bug report or feature request in
the affected repository. Follow the [code of conduct](https://github.com/edgard/.github/blob/master/CODE_OF_CONDUCT.md)
and [report security problems privately](https://github.com/edgard/.github/blob/master/SECURITY.md).

## Open a pull request

Use a [Conventional Commit](https://www.conventionalcommits.org/) title such as
`fix(api): handle missing inputs` or `docs: explain setup`. For squash merges, the title becomes the
commit subject. Choose `build`, `chore`, `ci`, `docs`, `feat`, `fix`, `perf`,
`refactor`, `revert`, `style` or `test`. A scope is optional. Put `!` before
the colon for a breaking change. The shared PR checks validate edited titles.

Work on a branch based on the default branch. Keep the change focused, explain why
it helps and link any related issue. In the PR template, record what you tested and any checks you could not run.

Before merging, update the branch, resolve conversations and wait for the
required checks, including Quality Gate where configured. Update any affected
documentation and describe how to recover from deployment or data changes.

## Check workflows

Run `actionlint -shellcheck shellcheck` and
`zizmor --offline --min-severity medium .github` in the project root.
The [shared workflow](https://github.com/edgard/.github/blob/master/.github/workflows/pr-checks.yml) also runs Dependency
Review. Its checkouts use read-only repository access. Do not pass secrets.
