# Marshalling of 'parallel' objects (not supported)

*Warning: Objects of this class are not possible to marshal. If
attempted, an error is produced.*

## Usage

``` r
# S3 method for class 'SOCKcluster'
marshal(x, ...)

# S3 method for class 'SOCKnode'
marshal(x, ...)

# S3 method for class 'SOCK0node'
marshal(x, ...)

# S3 method for class 'SOCKcluster'
marshallable(...)

# S3 method for class 'SOCKnode'
marshallable(...)

# S3 method for class 'SOCK0node'
marshallable(...)
```

## Arguments

- x:

  A
  [magick:magick-image](https://docs.ropensci.org/magick/reference/magick.html)
  object.

- ...:

  Not used.

## Value

A `marshalled` object as described in
[`marshal()`](https://marshal.futureverse.org/reference/marshal.md).
