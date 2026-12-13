# Marshalling of 'bigmemory' objects

Marshalling of 'bigmemory' objects

## Usage

``` r
# S3 method for class 'big.matrix'
marshal(x, ...)

# S3 method for class 'big.memory'
marshallable(...)
```

## Arguments

- x:

  A
  [bigmemory::big.matrix](https://rdrr.io/pkg/bigmemory/man/big.matrix.html)
  object.

- ...:

  Not used.

## Value

A `marshalled` object as described in
[`marshal()`](https://marshal.futureverse.org/reference/marshal.md).

## Details

[`bigmemory::write.big.matrix()`](https://rdrr.io/pkg/bigmemory/man/write.big.matrix.html)
is used to produce a marshalled version of the original object.
[`bigmemory::read.big.matrix()`](https://rdrr.io/pkg/bigmemory/man/write.big.matrix.html)
is used to reconstruct a version of the original object from the
marshalled object.

## Examples

``` r
if (requireNamespace("bigmemory", quietly = TRUE)) {
  library(bigmemory)
  
  x <- big.matrix(nrow = 3, ncol = 2, type = "double")
  x[] <- seq_along(x)
  
  ## Marshal
  x_ <- marshal(x)

  ## Unmarshal
  x2 <- unmarshal(x_)

  stopifnot(identical(x2[], x[]))
}
```
