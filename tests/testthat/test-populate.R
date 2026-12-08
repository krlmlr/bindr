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

test_that("existing active bindings that start with a dot are not replaced", {
  env <- new.env(parent = emptyenv())
  populate_env(env, ".y", function(name) "old")
  expect_error(
    populate_env(env, c("a", ".y"), function(name) "new"),
    "Not creating bindings for existing variables: .y",
    fixed = TRUE
  )
  expect_equal(env$.y, "old")
  expect_equal(names(env), ".y")
})

test_that("existing regular variables that start with a dot are not replaced", {
  env <- new.env(parent = emptyenv())
  assign(".x", 1, envir = env)
  expect_error(
    populate_env(env, c("a", ".x"), identity),
    "Not creating bindings for existing variables: .x",
    fixed = TRUE
  )
  expect_equal(env$.x, 1)
  expect_equal(names(env), ".x")
})

test_that("existing promises that start with a dot are detected without forcing", {
  env <- new.env(parent = emptyenv())
  forced <- FALSE
  delayedAssign(".p", forced <- TRUE, assign.env = env)
  expect_error(
    populate_env(env, list(quote(.p)), identity),
    "Not creating bindings for existing variables: .p",
    fixed = TRUE
  )
  expect_false(forced)
})

test_that("names that start with a dot can be created", {
  env <- new.env(parent = emptyenv())
  assign(".x", 1, envir = env)
  populate_env(env, c(".a", "b", "..c"), toupper)
  expect_equal(env$.a, ".A")
  expect_equal(env$b, "B")
  expect_equal(env$..c, "..C")
  expect_equal(env$.x, 1)
  expect_error(env$.a <- 1, "read-only")
})

test_that("duplicated names in a character vector are an error", {
  env <- new.env(parent = emptyenv())
  expect_error(
    populate_env(env, c("a", "b", "a", "c", "c", "a"), identity),
    "Not creating bindings for duplicated names: a, c",
    fixed = TRUE
  )
  expect_equal(names(env), character())
})

test_that("duplicated names in a list of symbols are an error", {
  env <- new.env(parent = emptyenv())
  expect_error(
    populate_env(env, list(quote(a), quote(b), quote(a)), identity),
    "Not creating bindings for duplicated names: a",
    fixed = TRUE
  )
  expect_equal(names(env), character())
})

test_that("duplicated names that start with a dot are an error", {
  env <- new.env(parent = emptyenv())
  expect_error(
    populate_env(env, c(".a", "b", ".a"), identity),
    "Not creating bindings for duplicated names: .a",
    fixed = TRUE
  )
  expect_equal(names(env), character())
})

test_that("names that differ only in their encoding mark are duplicates", {
  skip_if_not(l10n_info()[["UTF-8"]])
  utf8 <- "\u00e4"
  latin1 <- iconv(utf8, "UTF-8", "latin1")
  expect_false(identical(Encoding(utf8), Encoding(latin1)))
  env <- new.env(parent = emptyenv())
  expect_error(
    populate_env(env, c(utf8, latin1), identity),
    "Not creating bindings for duplicated names: ",
    fixed = TRUE
  )
  expect_equal(names(env), character())
})

test_that("at most six duplicated names are reported", {
  env <- new.env(parent = emptyenv())
  expect_error(
    populate_env(env, rep(letters[1:8], 2), identity),
    "Not creating bindings for duplicated names: a, b, c, d, e, f$"
  )
})

test_that("the environment is unchanged after a failed check", {
  env <- new.env(parent = emptyenv())
  populate_env(env, c("v", ".w"), function(name) "old")

  expect_error(
    populate_env(env, c("a", "b", ".w", "c"), function(name) "new"),
    "existing variables: .w",
    fixed = TRUE
  )
  expect_error(
    populate_env(env, c("a", "b", "v", "c"), function(name) "new"),
    "existing variables: v",
    fixed = TRUE
  )
  expect_error(
    populate_env(env, c("a", "b", ".c", "b"), function(name) "new"),
    "duplicated names: b",
    fixed = TRUE
  )

  expect_equal(sort(names(env)), c(".w", "v"))
  expect_equal(env$v, "old")
  expect_equal(env$.w, "old")
})
