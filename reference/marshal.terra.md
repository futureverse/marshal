# Marshalling of 'terra' objects

Marshalling of 'terra' objects

## Usage

``` r
# S3 method for class 'SpatVector'
marshal(terra, ...)

# S3 method for class 'SpatVector'
marshallable(...)
```

## Arguments

- terra:

  An
  [terra::SpatVector](https://rspatial.github.io/terra/reference/SpatVector-class.html).

- ...:

  Not used.

## Value

A `marshalled` object as described in
[`marshal()`](https://marshal.futureverse.org/reference/marshal.md).

## Details

[`terra::wrap()`](https://rspatial.github.io/terra/reference/wrap.html)
is used to produce a marshalled version of the original object.
[`terra::vect()`](https://rspatial.github.io/terra/reference/vect.html)
is used to reconstruct a version of the original object from the
marshalled object.

## Examples

``` r
if (requireNamespace("terra", quietly = TRUE)) {
  file <- system.file("ex/lux.shp", package = "terra")
  v <- terra::vect(file)
  
  ## Marshal SpatVector object
  v_ <- marshal(v)
  
  ## Unmarshal SpatVector object
  v2 <- unmarshal(v_)
  
  stopifnot(all.equal(v2, v, check.attributes = FALSE))
}
```
