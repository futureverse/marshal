library(marshal)

if (requireNamespace("tibble", quietly = TRUE)) {
  tb <- tibble::tibble(a = 1:3, b = letters[1:3])

  ## Assert marshallability
  stopifnot(marshallable(tb))

  ## Marshal
  tb_ <- marshal(tb)
  stopifnot(length(marshal:::find_references(tb_)) == 0L)

  ## Unmarshal
  tb2 <- unmarshal(tb_)
  stopifnot(identical(tb2, tb))

  ## Marshal and unmarshal again
  tb2_ <- marshal(tb2)
  tb3 <- unmarshal(tb2_)
  stopifnot(
    identical(tb2_, tb_),
    identical(tb3, tb2)
  )
}

if (requireNamespace("readr", quietly = TRUE)) {
  tf <- tempfile(fileext = ".csv")
  on.exit(unlink(tf), add = TRUE)

  ## Case 1: readr::read_csv() without parsing issues
  writeLines(c("a,b", "1,2", "3,4"), tf)
  df_ok <- readr::read_csv(tf, show_col_types = FALSE)
  stopifnot(
    typeof(attr(df_ok, "problems", exact = TRUE)) == "externalptr",
    marshallable(df_ok)
  )

  df_ok_ <- marshal(df_ok)
  stopifnot(length(marshal:::find_references(df_ok_)) == 0L)

  df_ok2 <- unmarshal(unserialize(serialize(df_ok_, NULL)))
  stopifnot(
    isTRUE(all.equal(df_ok2, df_ok, check.attributes = FALSE)),
    identical(readr::problems(df_ok2), readr::problems(df_ok)),
    nrow(readr::problems(df_ok2)) == 0L
  )

  ## Case 2: readr::read_csv() with parsing issues
  writeLines(c("a,b", "1,2", "x,4"), tf)
  df_err <- suppressWarnings(readr::read_csv(
    tf,
    col_types = readr::cols(a = readr::col_integer(), b = readr::col_integer())
  ))
  stopifnot(
    typeof(attr(df_err, "problems", exact = TRUE)) == "externalptr",
    marshallable(df_err)
  )

  df_err_ <- marshal(df_err)
  stopifnot(
    length(marshal:::find_references(df_err_)) == 0L,
    typeof(attr(df_err_[["marshalled"]], "problems", exact = TRUE)) != "externalptr"
  )

  df_err2 <- unmarshal(unserialize(serialize(df_err_, NULL)))
  stopifnot(
    isTRUE(all.equal(df_err2, df_err, check.attributes = FALSE)),
    identical(readr::problems(df_err2), readr::problems(df_err)),
    nrow(readr::problems(df_err2)) == 1L
  )

  ## Marshal and unmarshal again (problems is already a tbl_df)
  df_err2_ <- marshal(df_err2)
  df_err3 <- unmarshal(df_err2_)
  stopifnot(
    identical(df_err2_, df_err_),
    identical(df_err3, df_err2)
  )
}

if (requireNamespace("vroom", quietly = TRUE)) {
  tf2 <- tempfile(fileext = ".csv")
  on.exit(unlink(tf2), add = TRUE)
  writeLines(c("a,b", "1,2", "x,4"), tf2)

  dv <- suppressWarnings(vroom::vroom(
    tf2,
    col_types = vroom::cols(a = vroom::col_integer(), b = vroom::col_integer())
  ))
  stopifnot(
    typeof(attr(dv, "problems", exact = TRUE)) == "externalptr",
    marshallable(dv)
  )

  expected_problems <- vroom::problems(dv)
  dv_ <- marshal(dv)
  stopifnot(length(marshal:::find_references(dv_)) == 0L)

  dv2 <- unmarshal(unserialize(serialize(dv_, NULL)))
  stopifnot(
    isTRUE(all.equal(dv2, dv, check.attributes = FALSE)),
    identical(attr(dv2, "problems", exact = TRUE), expected_problems)
  )
}
