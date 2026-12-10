#' Create or populate an environment with parametrized active bindings
#'
#' Leverages [makeActiveBinding()][base::bindenv] by allowing parametrized functions
#' that take the name of the binding and an arbitrary number of additional arguments.
#'
#' Existing variables and bindings are never replaced.
#' It is an error if a name already exists in `env`, including names that start with a dot,
#' or if a name is given more than once.
#' In both cases, no binding is created.
#'
#' @param names A [name], or a list of names, or a character vector;
#'   in the latter case the names are mangled if they are not representable in the native encoding
#' @param fun A [function] with at least one argument, which will be called to compute the value of a binding.
#'   The function will be called with the binding name as first argument (unnamed),
#'   and `...` as additional arguments
#' @param ... Additional arguments to `fun`
#' @param .envir An [environment] that is an ancestor of the environment from which `fun` is called.
#'   Lookups from the caller of `fun` that follow inheritance, such as [eval.parent()], can reach objects in `.envir`.
#'   Internal variables of the same name can mask them.
#'   `.envir` does not change where `fun` finds the functions and variables it uses.
#'   As for any R function, this is the environment in which `fun` was defined.
#'   To let `fun` use helpers, define it where they are visible or set its [environment()].
#' @param .enclos The enclosing environment (`parent.env`) for the newly created environment
#' @return
#' `create_env()` returns the newly created environment.
#' `populate_env()` returns `env`, the environment it was given, invisibly.
#' Both environments contain the new active bindings.
#' @export
#'
#' @examples
#' env <- create_env(letters, paste0, "-lowercase")
#' env$a
#' env$c
#' env$Z
#' populate_env(env, LETTERS, paste0, "-uppercase")
#' env$a
#' env$Z
create_env <- function(names, fun, ..., .envir = parent.frame(), .enclos = parent.frame()) {
  env <- new.env(parent = .enclos, size = length(names))
  populate_env(env = env, names = names, fun = fun, ..., .envir = .envir)
  env
}

#' @param env An environment
#' @rdname create_env
#' @export
populate_env <- function(env, names, fun, ..., .envir = parent.frame()) {
  names <- check_names(names)
  chr_names <- vapply(names, as.character, character(1L))

  duplicates <- unique(chr_names[duplicated(chr_names)])
  if (length(duplicates) > 0) {
    stop(
      "Not creating bindings for duplicated names: ",
      paste(utils::head(duplicates, 6), collapse = ", ")
    )
  }

  # Only the names are read: reading values, as as.list() does,
  # would evaluate active bindings and force promises.
  collisions <- fast_intersect(chr_names, names(env))
  if (length(collisions) > 0) {
    stop(
      "Not creating bindings for existing variables: ",
      paste(utils::head(collisions, 6), collapse = ", ")
    )
  }

  make_active_binding_fun <- make_make_active_binding_fun(.envir)

  lapply(names, function(name) {
    makeActiveBinding(name, make_active_binding_fun(name, fun, ...), env)
  })

  invisible(env)
}

check_names <- function(names) {
  if (is.character(names)) {
    enc_names <- to_symbol_encoding(names)
    diff <- names != enc_names
    if (any(diff)) {
      warning("Mangling the following names: ",
              paste0(names[diff], " -> ", enc_names[diff], collapse = ", "),
              ". Use enc2native() to avoid the warning.", call. = FALSE)
    }
    lapply(enc_names, as.name)
  } else if (all(vapply(names, is.name, logical(1L)))) {
    names
  } else {
    stop("Expecting a list of names or a character vector", call. = FALSE)
  }
}

to_symbol_encoding <- function(x) enc2native(x)

make_make_active_binding_fun <- function(.envir) {
  make_active_binding_fun <- function(name, fun, ...) {
    force(name)
    bindr_fun <- fun
    list(...)
    function(value) {
      if (!missing(value)) {
        stop("Binding is read-only.", call. = FALSE)
      }
      bindr_fun(name, ...)
    }
  }

  environment(make_active_binding_fun) <- .envir
  make_active_binding_fun
}
