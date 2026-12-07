<!-- NEWS.md is maintained by https://fledge.cynkra.com, contributors should not edit this file -->

# bindr 0.1.3.9024 (2026-12-03)

## Chore

- Auto-update from GitHub Actions (#105).


# bindr 0.1.3.9023 (2026-11-27)

## Chore

- Tidy DESCRIPTION with usethis::use_tidy_description() (#103).

## Continuous integration

- Sync the workflows with cynkra/cynkratemplate (#102).


# bindr 0.1.3.9022 (2026-11-27)

## Continuous integration

- Sync the workflows with cynkra/cynkratemplate (#100).


# bindr 0.1.3.9021 (2026-10-10)

## Chore

- Auto-update from GitHub Actions (#98).


# bindr 0.1.3.9020 (2026-09-27)

## Continuous integration

- Run coverage checks after pkgdown push.

## Uncategorized

- Feat(ci): Render `README.md` and `index.md` in CI (cynkra/cynkratemplate#118).


# bindr 0.1.3.9019 (2026-09-26)

- Refactor(ci): Serve the revdep scripts with the actions instead of copying them (cynkra/cynkratemplate#149).

- Feat(ci): Run R-hub checks on every `cran-*` push, through `rhub-setup` and `rhub-check` actions (cynkra/cynkratemplate#145).

- Feat(ci): Report coverage on pull requests from this repository (cynkra/cynkratemplate#146).

- Ci: Bound every job with `timeout-minutes` (cynkra/cynkratemplate#144).

- Fix(revdep2): Let a slice with no packages check nothing instead of failing (cynkra/cynkratemplate#150).

- Feat: Build a binary package in every check job and share it as an artifact (cynkra/cynkratemplate#141).

- Fix(ci): Collect the fleet's workflow fixes after the move to central actions (cynkra/cynkratemplate#139).


# bindr 0.1.3.9018 (2026-09-26)

## Documentation

- Break lines at meaning boundaries (#91).

- Point the coverage badge at the branch that exists (#88).

- Harmonize README and pkgdown front page rendering (#89).

- Use `pak::pak()` for the development install (#86).


# bindr 0.1.3.9017 (2026-09-13)

## Chore

- Remove Copilot setup steps.

## Uncategorized

- Refactor(ci): Serve the actions from this repository instead of copying them (cynkra/cynkratemplate#121).

- Refactor(ci): Move every script out of the workflows and into a named action (cynkra/cynkratemplate#120).

- Refactor(ci): Make an action of what the workflows say more than once.

- Refactor(ci): Move every script that could change out of the workflows.

- Refactor(ci): Extract the last three scripts, which only a named action can hold.

- Fix(ci): Keep the raw name expression out of the running job's step list (cynkra/cynkratemplate#119).

- Fix(fledge): Push the bump to the default branch wherever that is allowed (cynkra/cynkratemplate#117).

- Fix(ci): Make a failing `rcc` run say what failed, and link to it (cynkra/cynkratemplate#115).

- Fix(ci): Exempt deprecation warnings from the roxygenize warning gate (cynkra/cynkratemplate#114).


# bindr 0.1.3.9016 (2026-09-13)

## Features

### ci

- Align the `revdep2`, `revdep4` and `revdepx` subsystems with `rigraph`.

## Uncategorized

- Perf(revdepx): Compile the revdeps' checks through ccache.

- Fix(ci): Survive an archived CRAN package, and install it from where it still lives.

- Ci: Fail the roxygenize step on roxygen2 warnings (#111).


# bindr 0.1.3.9015 (2026-09-05)

## Bug fixes

### ci

- Backport kit fixes from `rigraph`, `duckdb-r` and `dm`.


# bindr 0.1.3.9014 (2026-08-08)

## Continuous integration

- Wrap the commit status update into an action.

- Route ccache through one-word compiler wrappers on Unix.

- Name every step and restore the log entry `setup-pandoc` swallows.


# bindr 0.1.3.9013 (2026-08-06)

## Continuous integration

- Add sharded `revdep2` workflow.

## Uncategorized

- Ci: Harden `workflow_run` workflows against untrusted pull requests (#106).

- Ci: Pin third-party actions to commits and let Renovate keep them pinned (#105).


# bindr 0.1.3.9012 (2026-08-05)

## Chore

- Auto-update from GitHub Actions (#81).

## Continuous integration

- Remove unused pr-commands workflow.

## Uncategorized

- Ci: Give every workflow and job an explicit `permissions` block (#103).

- Ci: Pass workflow context through the environment, not into script text (#102).

- Ci: Add a Windows arm64 (`windows-11-arm`) check on R-release (#99).


# bindr 0.1.3.9011 (2026-07-28)

- Ci: Run all smoke-test checks even when one fails (#97).

- Ci: Apply matrix `env` vars in the workflow, not in custom actions (#95).

- Ci: Link the responsible workflow run in snapshot update PRs (#96).


# bindr 0.1.3.9010 (2026-07-25)

## Continuous integration

- Lock down `format-suggest` egress (audit → block).


# bindr 0.1.3.9009 (2026-07-24)

## Bug fixes

### ci

- Emit empty package matrix when there are no (rev)deps.

## Uncategorized

- Ci: Harden `format-suggest` against `pull_request_target` pwn requests (#93).


# bindr 0.1.3.9008 (2026-07-22)

## Continuous integration

- Run on Ubuntu 26.04.

- Align workflows with template.


# bindr 0.1.3.9007 (2026-05-24)

## Continuous integration

- Update ccache-action reference.

- Bump action version.


# bindr 0.1.3.9006 (2026-05-16)

- Ci: Unify fledge.yaml across cynkratemplate and fledge (#86).


# bindr 0.1.3.9005 (2026-05-14)

## Chore

- Add ccache to `.gitignore` and `.Rbuildignore`.

## Continuous integration

- Create snapshot update PR against correct branch.

- Add reference to `/apply-patch` workflow in commit message.

- Clarify rationale for not deploying on schedule.

- Only run fledge on pushes to main.

- Tweak fledge workflow and ccache action.


# bindr 0.1.3.9004 (2026-05-06)

## Continuous integration

- Cosmetics.

- Bump action versions.

- Install clang-format-21.

- Align fledge workflow.

- Harmonize.


# bindr 0.1.3.9003 (2026-05-04)

## Chore

- Auto-update from GitHub Actions (#66).


# bindr 0.1.3.9002 (2026-03-08)

## Chore

- Auto-update from GitHub Actions (#64).


# bindr 0.1.3.9001 (2026-01-14)

## Continuous integration

- Fix comment (#62).

- Tweaks (#61).

- Test all R versions on branches that start with cran- (#60).


# bindr 0.1.3.9000 (2025-12-02)

## fledge

- CRAN release v0.1.3 (#58).


# bindr 0.1.3 (2025-12-01)

## Chore

- Migrate from defunct `with_mock()` to `with_mocked_bindings()` (#45, #54).


# bindr 0.1.2 (2024-11-21)

## Feature

- The call stack for a failure in an active binding now contains a reference to `bindr_fun()` instead of `fun()`, to hint at what might have went wrong.


# bindr 0.1.1 (2018-03-13)

- Improve performance for very large environments for `create_env()` and `populate_env()`.

- Force the `fun` argument just to be sure.


# bindr 0.1 (2016-11-12)

Initial release.

- Functions `create_env()` and `populate_env()`.
    - Create or populate an environment with one or more active bindings, where the value is computed by calling a function and passing the name of the binding, and an arbitrary number of additional arguments (named or unnamed).
    - Not overwriting existing bindings or variables.
    - Names can be passed as symbols (`name`) or character strings (`character`), with warning if the conversion fails.
