# Marshalling of 'rJava' objects (not supported)

*Warning: Objects of this class are not possible to marshal. If
attempted, an error is produced.*

## Usage

``` r
# S3 method for class 'jclassName'
marshal(x, ...)

# S3 method for class 'jobjRef'
marshal(x, ...)

# S3 method for class 'jclassName'
marshallable(...)

# S3 method for class 'jobjRef'
marshallable(...)
```

## Arguments

- x:

  "rJava" object.

- ...:

  Not used.

## Value

A `marshalled` object as described in
[`marshal()`](https://marshal.futureverse.org/reference/marshal.md).
