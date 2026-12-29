# guidance

Use this package when you need the parts of a set of texts that fit one subject, each part with its condition.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/guidance", branch: "main")`
- `.product(name: "Guidance", package: "guidance")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Guidance` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Guidance

- `Guidance` (enum)
- `Guidance.Answer` (struct)
- `Guidance.Bound` (struct)
- `Guidance.Condition` (enum)
- `Guidance.Fact` (struct)
- `Guidance.Fitting` (struct)
- `Guidance.Part` (struct)
- `Guidance.Rule` (struct)
- `Guidance.Rule.Basis` (enum)
- `Guidance.Rule.Case` (struct)
- `Guidance.Rule.Check` (enum)
- `Guidance.Rule.Example` (struct)
- `Guidance.Rule.Example.Outcome` (enum)
- `Guidance.Rule.Repair` (enum)
