import Guidance
import Testing

extension `Guidance Tests` {
    @Suite
    struct Rule {
        typealias Subject = `Guidance Tests`.Subject
        typealias Value = Guidance.Rule<Subject>

        static func rule(_ check: Value.Check, basis: Value.Basis = .judgement(nil)) -> Value {
            Value(
                "short name",
                statement: "A name is short.",
                reason: "A long one is not read.",
                basis: basis,
                fix: "cut it",
                applies: .holds(`Guidance Tests`.a),
                check: check,
                examples: [
                    .breach("long", at: "A.swift", "let abcdef = 1"),
                    .passes("short", at: "A.swift", "let a = 1"),
                    .outside("in a manifest", at: "Package.swift", "let package = 1"),
                    .missed("in a comment", at: "A.swift", why: "comments are not read", "// abcdef"),
                ]
            )
        }

        @Test
        func `the message is the id, the statement, the reason and the fix`() {
            let rule = Self.rule(.detector(sees: "a `let`", repair: .cheap))
            #expect(rule.message() == "[short name]: A name is short. A long one is not read. Fix: cut it")
        }

        @Test
        func `the message begins with what was found and ends with the fix of that finding`() {
            let rule = Self.rule(.detector(sees: "a `let`", repair: .cheap), basis: .judgement("N1"))
            #expect(
                rule.message("`abcdef` is long.", fix: "write `a`")
                    == "[short name] [N1]: `abcdef` is long. A name is short. A long one is not read. Fix: write `a`"
            )
        }

        @Test(arguments: [Value.Basis.judgement(nil), .test("a long name"), .link("https://swift.org"), .unstated])
        func `only a citation is part of the message`(basis: Value.Basis) {
            let check = Value.Check.detector(sees: "a `let`", repair: .cheap)
            #expect(Self.rule(check, basis: basis).message() == Self.rule(check).message())
        }

        @Test
        func `a rule is shown before the work when nothing checks it or its repair is expensive`() {
            #expect(Self.rule(.none(why: "taste")).isShownBefore)
            #expect(Self.rule(.detector(sees: "a `let`", repair: .expensive(why: "rows are written"))).isShownBefore)
            #expect(!Self.rule(.detector(sees: "a `let`", repair: .cheap)).isShownBefore)
        }

        @Test
        func `only a detector says what it sees`() {
            #expect(Value.Check.detector(sees: "a `let`", repair: .cheap).sees == "a `let`")
            #expect(Value.Check.none(why: "taste").sees == nil)
        }

        @Test
        func `a rule applies where its condition holds`() {
            let rule = Self.rule(.none(why: "taste"))
            #expect(Subject.all.allSatisfy { rule.applies($0) == $0.a })
        }

        @Test
        func `an example states its outcome`() {
            let outcomes = Self.rule(.none(why: "taste")).examples.map(\.outcome)
            #expect(outcomes == [.breach(1), .passes, .outside, .missed(why: "comments are not read")])
            #expect(Self.rule(.none(why: "taste")).examples.map(\.isMissed) == [false, false, false, true])
        }
    }
}
