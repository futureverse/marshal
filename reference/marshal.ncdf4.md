# Marshalling of 'ncdf4' objects

Marshalling of 'ncdf4' objects

## Usage

``` r
# S3 method for class 'ncdf4'
marshal(x, ...)

# S3 method for class 'ncdf4'
marshallable(...)
```

## Arguments

- x:

  A [ncdf4:ncdf4](https://rdrr.io/pkg/ncdf4/man/nc_create.html) object.

- ...:

  Not used.

## Value

A `marshalled` object as described in
[`marshal()`](https://marshal.futureverse.org/reference/marshal.md).

## Details

[`base::readBin()`](https://rdrr.io/r/base/readBin.html) is used to
produce a marshalled version of the original object.
[`base::writeBin()`](https://rdrr.io/r/base/readBin.html) and
[`ncdf4::nc_open()`](https://rdrr.io/pkg/ncdf4/man/nc_open.html) are
used to reconstruct a version of the original object from the marshalled
object.

## Examples

``` r
if (requireNamespace("ncdf4", quietly = TRUE)) {
  library(ncdf4)
  
  ## Create a temporary NCDF file
  tf <- tempfile(fileext = ".nc")
  
  x <- ncvar_def("x", units = "count", dim = list())
  nf <- nc_create(tf, x)
  ncvar_put(nf, x, 42)
  print(nf)
  nc_close(nf)
  rm(list = c("nf", "x"))

  ## Open NCDF file
  nf <- nc_open(tf)
  y <- ncvar_get(nf, "x")

  ## Marshal
  nf_ <- marshal(nf)

  ## Unmarshal
  nf2 <- unmarshal(nf_)

  y2 <- ncvar_get(nf2, "x")
  stopifnot(identical(y2, y))
}
#> File /tmp/hb/RtmpfOIqXl/file2620b151325fac.nc (NC_FORMAT_CLASSIC):
#> 
#>      1 variables (excluding dimension variables):
#>         float x[]   
#>             units: count
#> 
#>      0 dimensions:
```
