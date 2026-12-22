#' Marshalling of 'tibble' objects
#'
#' @param x
#' A [tibble::tbl_df] object.
#'
#' @param \dots Not used.
#'
#' @return
#' A `marshalled` object as described in [marshal()].
#'
#' @details
#' A `tbl_df` object produced by **readr** or **vroom** may contain an
#' external pointer in its `problems` attribute. If so, `marshal()`
#' materializes that attribute using [vroom::problems()] so that the
#' marshalled object contains no external references.
#'
#' @example incl/marshal.tibble.R
#'
#' @rdname marshal.tibble
#' @aliases marshal.tbl_df
#' @export
marshal.tbl_df <- function(x, ...) {
  ## Materialize 'problems' stored as an external pointer?
  problems <- attr(x, "problems", exact = TRUE)
  if (typeof(problems) == "externalptr") {
    attr(x, "problems") <- vroom::problems(x)
  }

  res <- list(
    marshalled = x
  )
  class(res) <- marshal_class(x)

  ## IMPORTANT: We don't want any of the input arguments
  ## to be part of the unmarshal() environment
  rm(list = c("x", names(list(...))))

  res[["unmarshal"]] <- unmarshal_tbl_df
  assert_no_references(res)
  res
}

unmarshal_tbl_df <- function(x, ...) {
  res <- x[["marshalled"]]
  stopifnot(all.equal(class(res), marshal_unclass(x), check.attributes = FALSE))
  res
}


#' @rdname marshal.tibble
#' @aliases marshallable.tbl_df
#' @export
marshallable.tbl_df <- function(...) {
  TRUE
}
