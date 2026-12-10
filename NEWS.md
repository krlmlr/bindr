<!-- NEWS.md is maintained by https://fledge.cynkra.com, contributors should not edit this file -->

# bindr (development version)

Changes since v0.2.0: <https://github.com/krlmlr/bindr/compare/v0.2.0...main>

# bindr 0.2.0 (2026-12-10)

## Breaking changes

- `populate_env()` and `create_env()` now stop when an existing name starts with a dot, and when a name is given more than once.
  Before, such a call silently replaced a binding, against the documented promise never to overwrite (#115).

  ```r
  create_env(c("a", "a"), paste0, "-x")
  #> Error in populate_env(env = env, names = names, fun = fun, ..., .envir = .envir) :
  #>   Not creating bindings for duplicated names: a
  ```

## Bug fixes

- `populate_env()` no longer evaluates the active bindings and promises that already exist in the environment when it checks for name collisions (#111).

## Documentation

- The documentation of `.envir` now says what the argument does: it does not change where `fun` finds the functions and variables it uses (#114).

- The README states the goals and non-goals of the package (#92).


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
