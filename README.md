# w3c-xml-schema-2

An independent implementation of W3C XML Schema 2. Not affiliated with, endorsed by or certified by the W3C.

Use this package when you need the built-in datatypes, facets, qualified names and simple types of W3C XML Schema as Swift values.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/w3c-xml-schema-2", branch: "main")`
- `.product(name: "W3C XML Schema 2", package: "w3c-xml-schema-2")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `W3C XML Schema 2` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### W3C_XML_Schema_2

- `W3C.XML.Schema.2` (enum)
- `W3C.XML.Schema.2.Datatype` (enum)
- `W3C.XML.Schema.2.Error` (enum)
- `W3C.XML.Schema.2.Facet` (enum)
- `W3C.XML.Schema.2.QName` (struct)
- `W3C.XML.Schema.2.SimpleType` (struct)
- `W3C.XML.Schema.2.SimpleType.Base` (enum)
- `W3C.XML.Schema.2.SimpleType.Variety` (enum)

## Left out

- The values of the datatypes: a datatype is named, and its text is read by whoever needs the value
- Checking a text against facets: facets are read into values and not enforced

## Notice

The notices of third-party material are in [NOTICE.md](NOTICE.md).
