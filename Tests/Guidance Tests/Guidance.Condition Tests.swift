import Guidance
import Testing

extension `Guidance Tests` {
    @Suite
    struct Condition {
        typealias Subject = `Guidance Tests`.Subject
        typealias Value = Guidance.Condition<Subject>

        static var a: Value { Value.holds(`Guidance Tests`.a) }
        static var b: Value { Value.holds(`Guidance Tests`.b) }
        static var c: Value { Value.holds(`Guidance Tests`.c) }

        static func same(_ lhs: Value, _ rhs: Value) -> Bool {
            Subject.all.allSatisfy { lhs($0) == rhs($0) }
        }

        @Test
        func `always fits every subject`() {
            #expect(Subject.all.allSatisfy { Value.always($0) })
        }

        @Test
        func `holds follows its fact`() {
            #expect(Subject.all.allSatisfy { Self.a($0) == $0.a })
        }

        @Test
        func `all of nothing is always and any of nothing is never`() {
            #expect(Self.same(.all([]), .always))
            #expect(Self.same(.any([]), .not(.always)))
        }

        @Test
        func `not is an involution`() {
            #expect(Self.same(.not(.not(Self.a)), Self.a))
        }

        @Test
        func `all and any are commutative and associative`() {
            let (a, b, c) = (Self.a, Self.b, Self.c)
            #expect(Self.same(.all([a, b]), .all([b, a])))
            #expect(Self.same(.any([a, b]), .any([b, a])))
            #expect(Self.same(.all([.all([a, b]), c]), .all([a, .all([b, c])])))
            #expect(Self.same(.any([.any([a, b]), c]), .any([a, .any([b, c])])))
        }

        @Test
        func `all and any distribute over each other`() {
            let (a, b, c) = (Self.a, Self.b, Self.c)
            #expect(Self.same(.all([a, .any([b, c])]), .any([.all([a, b]), .all([a, c])])))
            #expect(Self.same(.any([a, .all([b, c])]), .all([.any([a, b]), .any([a, c])])))
        }

        @Test
        func `De Morgan's laws hold`() {
            let (a, b) = (Self.a, Self.b)
            #expect(Self.same(.not(.all([a, b])), .any([.not(a), .not(b)])))
            #expect(Self.same(.not(.any([a, b])), .all([.not(a), .not(b)])))
        }

        @Test
        func `a condition and its complement`() {
            #expect(Self.same(.all([Self.a, .not(Self.a)]), .not(.always)))
            #expect(Self.same(.any([Self.a, .not(Self.a)]), .always))
        }

        @Test
        func `absorption holds`() {
            let (a, b) = (Self.a, Self.b)
            #expect(Self.same(.all([a, .any([a, b])]), a))
            #expect(Self.same(.any([a, .all([a, b])]), a))
        }

        @Test
        func `reasons name the facts that made it fit, once each, in order`() {
            let subject = Subject(a: true, b: false, c: true)
            let condition = Value.all([Self.c, .any([Self.b, Self.a, Self.c]), .not(Self.b)])
            #expect(condition.reasons(subject) == ["c", "a"])
            #expect(Value.always.reasons(subject) == [])
            #expect(Self.b.reasons(subject) == nil)
        }
    }
}
