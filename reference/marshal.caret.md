# Marshalling of 'caret:train' objects

Marshalling of 'caret:train' objects

## Usage

``` r
# S3 method for class 'train'
marshal(train, ...)

# S3 method for class 'train'
marshallable(...)
```

## Arguments

- train:

  A [caret::train](https://rdrr.io/pkg/caret/man/train.html) object.

- ...:

  Not used.

## Value

A `marshalled` object as described in
[`marshal()`](https://marshal.futureverse.org/reference/marshal.md).

## Details

`bundle::bundle()` is used to produce a marshalled version of the
original object. `bundle::unbundle()` is used to reconstruct a version
of the original object from the marshalled object.
