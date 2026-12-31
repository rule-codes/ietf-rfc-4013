# ietf-rfc-4013

An independent implementation of IETF RFC 4013. Not affiliated with, endorsed by or certified by the IETF.

Use this package when you prepare a user name or password with SASLprep (RFC 4013), as SCRAM and other SASL mechanisms require.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-4013", branch: "main")`
- `.product(name: "IETF RFC 4013", package: "ietf-rfc-4013")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 4013` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_4013

- `IETF.RFC.4013` (enum)
- `IETF.RFC.4013.Prepared` (struct)
