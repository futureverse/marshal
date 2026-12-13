# Marshalling of an R objects

Marshalling of an R objects

## Usage

``` r
# Default S3 method
marshal(x, ...)
```

## Arguments

- x:

  An R object.

- ...:

  Not used.

## Value

A `marshalled` object as described in
[`marshal()`](https://marshal.futureverse.org/reference/marshal.md).

## Details

This is the default, fallback method for marshalling of an R object. It
assumes that the object do not need specific marshalling, but can be
serialized as-is. All this default method does is wrapping the original
object up in a `marshalled` object, so that the original object can be
recovered via `unmarshalled()`.

## Examples

``` r
x <- data.frame(a = 1:3, b = letters[1:3])
x_ <- marshal(x)
x2 <- unmarshal(x_)
stopifnot(identical(x2, x))

```
