# Marshalling of 'h2o' objects

Marshalling of 'h2o' objects

## Usage

``` r
# S3 method for class 'H2OAutoML'
marshal(x, ...)

# S3 method for class 'H2OMultinomialModel'
marshal(x, ...)

# S3 method for class 'H2OBinomialModel'
marshal(x, ...)

# S3 method for class 'H2ORegressionModel'
marshal(x, ...)

# S3 method for class 'H2OAutoML'
marshallable(...)

# S3 method for class 'H2OMultinomialModel'
marshallable(...)

# S3 method for class 'H2OBinomialModel'
marshallable(...)

# S3 method for class 'H2ORegressionModel'
marshallable(...)
```

## Arguments

- x:

  An "h2o" object.

- ...:

  Not used.

## Value

A `marshalled` object as described in
[`marshal()`](https://marshal.futureverse.org/reference/marshal.md).

## Details

[`h2o::h2o.save_mojo()`](https://rdrr.io/pkg/h2o/man/h2o.save_mojo.html)
and
[`h2o::h2o.saveModel()`](https://rdrr.io/pkg/h2o/man/h2o.saveModel.html)
are used to produce a marshalled version of the original object.
[`h2o::h2o.import_mojo()`](https://rdrr.io/pkg/h2o/man/h2o.import_mojo.html)
and
[`h2o::h2o.loadModel()`](https://rdrr.io/pkg/h2o/man/h2o.loadModel.html)
are used to reconstruct a version of the original object from the
marshalled object.
