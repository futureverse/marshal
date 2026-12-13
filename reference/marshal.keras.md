# Marshalling of 'keras' objects

Marshalling of 'keras' objects

## Usage

``` r
# S3 method for class 'keras.engine.base_layer.Layer'
marshal(model, ...)

# S3 method for class 'keras.engine.base_layer.Layer'
marshallable(...)
```

## Arguments

- model:

  A
  [keras:keras.engine.base_layer.Layer](https://rdrr.io/pkg/keras/man/keras_model.html)
  object.

- ...:

  Not used.

## Value

A `marshalled` object as described in
[`marshal()`](https://marshal.futureverse.org/reference/marshal.md).

## Details

[`keras::serialize_model()`](https://rdrr.io/pkg/keras/man/serialize_model.html)
is used to produce a marshalled version of the original object.
[`keras::unserialize_model()`](https://rdrr.io/pkg/keras/man/serialize_model.html)
is used to reconstruct a version of the original object from the
marshalled object.

## Examples

``` r
## Run only in interactive mode, because example takes > 5 seconds,
## which is longer than what is allowed on CRAN
if (interactive() && requireNamespace("keras", quietly = TRUE)) {
  library(keras)
  
  ## Create a keras model (adopted from {keras} vignette)
  inputs <- layer_input(shape = shape(32))
  outputs <- layer_dense(inputs, units = 1L)
  model <- keras_model(inputs, outputs)
  model <- compile(model, optimizer = "adam", loss = "mean_squared_error")
  print(model)

  ## Not needed anymore
  rm(list = c("inputs", "outputs"))

  ## Marshal
  model_ <- marshal(model)
  
  ## Unmarshal
  model2 <- unmarshal(model_)
  
  stopifnot(
    identical(summary(model2), summary(model))
  )


  ## Fitted keras model (adopted from {keras} vignette)
  test_input <- array(runif(128 * 32), dim = c(128, 32))
  test_target <- array(runif(128), dim = c(128, 1))
  hist <- fit(model, test_input, test_target)
  print(hist)
  print(model)
  
  ## Not needed anymore
  rm(list = "test_target")
  
  ## Marshal
  model_ <- marshal(model)
  
  ## Unmarshal
  model2 <- unmarshal(model_)
  
  stopifnot(
    identical(summary(model2), summary(model)),
    identical(stats::predict(model2, test_input), stats::predict(model, test_input))
  )
}
```
