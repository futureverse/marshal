# Marshalling of 'xgboost' objects

Marshalling of 'xgboost' objects

## Usage

``` r
# S3 method for class 'xgb.DMatrix'
marshal(x, ...)

# S3 method for class 'xgb.Booster'
marshal(x, ...)

# S3 method for class 'xgb.Booster'
marshallable(...)

# S3 method for class 'xgb.DMatrix'
marshallable(...)
```

## Arguments

- x:

  An
  [xgboost::xgb.DMatrix](https://rdrr.io/pkg/xgboost/man/xgb.DMatrix.html)
  or an `xgboost:xgb.Booster` object.

- ...:

  Not used.

## Value

A `marshalled` object as described in
[`marshal()`](https://marshal.futureverse.org/reference/marshal.md).

## Details

[`xgboost::xgb.DMatrix.save()`](https://rdrr.io/pkg/xgboost/man/xgb.DMatrix.save.html)
is used to produce a marshalled version of the original object.
[`xgboost::xgb.DMatrix()`](https://rdrr.io/pkg/xgboost/man/xgb.DMatrix.html)
is used to reconstruct a version of the original object from the
marshalled object.
