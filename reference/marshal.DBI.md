# Marshalling of 'DBI:DBIConnection' objects (not supported)

*Warning: Objects of this class are not possible to marshal. If
attempted, an error is produced.*

## Usage

``` r
# S3 method for class 'DBIConnection'
marshal(x, ...)

# S3 method for class 'DBIConnection'
marshallable(...)
```

## Arguments

- x:

  A
  [DBI::DBIConnection](https://dbi.r-dbi.org/reference/DBIConnection-class.html)
  object.

- ...:

  Not used.

## Value

A `marshalled` object as described in
[`marshal()`](https://marshal.futureverse.org/reference/marshal.md).
