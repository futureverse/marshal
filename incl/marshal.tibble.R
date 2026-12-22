if (requireNamespace("tibble", quietly = TRUE)) {
  tb <- tibble::tibble(a = 1:3, b = letters[1:3])

  ## Marshal
  tb_ <- marshal(tb)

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
