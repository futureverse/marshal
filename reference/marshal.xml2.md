# Marshalling of 'xml2' objects

Marshalling of 'xml2' objects

## Usage

``` r
# S3 method for class 'xml_document'
marshal(xml2, ...)

# S3 method for class 'xml_nodeset'
marshal(xml2, ...)

# S3 method for class 'xml_document'
marshallable(...)

# S3 method for class 'xml_nodeset'
marshallable(...)
```

## Arguments

- xml2:

  A [xml2::xml_document](http://xml2.r-lib.org/reference/oldclass.md) or
  similar.

- ...:

  Not used.

## Value

A `marshalled` object as described in
[`marshal()`](https://marshal.futureverse.org/reference/marshal.md).

## Details

[`xml2::xml_serialize()`](http://xml2.r-lib.org/reference/xml_serialize.md)
is used to produce a marshalled version of the original object.
[`xml2::xml_unserialize()`](http://xml2.r-lib.org/reference/xml_serialize.md)
is used to reconstruct a version of the original object from the
marshalled object.

## Examples

``` r
if (requireNamespace("xml2", quietly = TRUE)) {
  doc <- xml2::read_xml("<body></body>")

  ## Marshal 'xml_document' object
  doc_ <- marshal(doc)

  ## Unmarshal 'xml_document' object
  doc2 <- unmarshal(doc_)

  stopifnot(all.equal(doc2, doc))
}
```
