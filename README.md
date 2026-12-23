# guidance

Use this package when you hold texts written for a reader, each fit for some subjects and not for others, and want to give one subject the texts that fit it. You state yes/no facts of the subject, give each text a condition over those facts, and get the fitting texts in your order, with the facts that made each one fit, within a size you set. Start from `Guidance.Answer.init(_:subject:bound:)`. A rule is stated once as a `Guidance.Rule`: its message, its place in a list of rules and the examples that test its check come from that one value. For the yes/no test behind a fact, use `predicate` (`Predicate<T>`). For the JSON text of an answer, use `json` (`JSON`).

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/guidance", branch: "main")`
- `.product(name: "Guidance", package: "guidance")`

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
- `Guidance.Fact` (struct)
- `Guidance.Condition` (enum)
- `Guidance.Part` (struct)
- `Guidance.Bound` (struct)
- `Guidance.Fitting` (struct)
- `Guidance.Answer` (struct)
- `Guidance.Rule` (struct)

## Laws

- The same parts and the same subject give the same answer.
- The answer gives the fitting parts in the order in which the parts are declared.
- The text of a part in the answer is equal to its source, byte for byte.
- The bound is the most bytes of UTF-8 text that one answer gives. The answer holds the fitting parts, in order, until the next one does not fit within the bound. That part and every fitting part after it are past the bound: the answer counts them in `past` and gives none of their text. A part is never cut.
- A part's text is read only when its part fits and is within the bound, and at most once for each answer. A part given with `read:` therefore needs no text in memory until it is given.
- `always` fits every subject. `holds(fact)` fits a subject when the fact's test accepts it.
- `all`, `any` and `not` follow Boolean algebra. `all` and `any` are commutative and associative, and each distributes over the other. `not` is an involution. De Morgan's laws hold. `all([])` fits every subject and `any([])` fits none.
- Two facts are equal when their names are.
- The facts of a fitting part are the names of the facts that made its condition fit, each once, in the order in which the condition names them: each fact of `holds` that holds, every child of `all`, and only the children of `any` that fit. `not` and `always` add no fact.
- The JSON form of an answer is an object with `parts` and `past`; each part is an object with `id`, `text` and `facts`. Reading that form back gives the same answer.
- A rule's message is `[id]: found statement reason here Fix: fix`, with the citation of its judgement after the id. What was found, what holds only here and another fix belong to one finding; the statement and the reason are the same in each. A reason or a fix that the rule does not state is left out.
- A rule is shown before the work when nothing checks it, or when repairing it afterwards is expensive.
- An example names the subject it stands at, so the rule's condition is tested on it. An example is a breach, passes, stands outside (the rule does not apply there), or is missed: a breach that the check does not see yet, with the reason.
- The basis says what the reason rests on: a judgement, with its citation when it has one; a test, by name; a link; or unstated, when nobody has said. It is no part of the message, except a citation.
