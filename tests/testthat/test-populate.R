context("populate")

test_that("can populate existing env", {
  env <- new.env(parent = emptyenv())
  populate_env(env, letters, identity)
  expect_equal(env$a, quote(a))
  expect_equal(env$k, quote(k))
  expect_null(env$Z)
})

test_that("cannot update existing vars", {
  env <- new.env(parent = emptyenv())
  populate_env(env, "v", identity)
  expect_error(populate_env(env, letters, identity), "existing")
})

test_that("existing active bindings are not evaluated", {
  env <- new.env(parent = emptyenv())
  populate_env(env, "v", function(name) stop("Evaluated ", name))
  expect_error(populate_env(env, letters[1:3], identity), NA)
  expect_equal(env$a, quote(a))
  expect_error(env$v, "Evaluated v")
})

test_that("existing promises are not forced", {
  env <- new.env(parent = emptyenv())
  forced <- FALSE
  delayedAssign("v", forced <- TRUE, assign.env = env)
  populate_env(env, letters[1:3], identity)
  expect_false(forced)
  expect_equal(env$a, quote(a))
  expect_true(env$v)
  expect_true(forced)
})

test_that("collisions with unevaluated bindings are detected", {
  env <- new.env(parent = emptyenv())
  populate_env(env, "v", function(name) stop("Evaluated ", name))
  delayedAssign("w", stop("Forced w"), assign.env = env)
  expect_error(
    populate_env(env, c("a", "v"), identity),
    "Not creating bindings for existing variables: v",
    fixed = TRUE
  )
  expect_error(
    populate_env(env, list(quote(w)), identity),
    "Not creating bindings for existing variables: w",
    fixed = TRUE
  )
  expect_false(exists("a", env, inherits = FALSE))
})
