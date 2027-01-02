import Guidance
import Testing

@Suite struct `Logic.Formula Tests` {
    typealias Subject = `Guidance Tests`.Subject
    typealias Value = Logic.Formula<Guidance.Fact<Subject>>

    static var a: Value { .atom(`Guidance Tests`.a) }
    static var b: Value { .atom(`Guidance Tests`.b) }
    static var c: Value { .atom(`Guidance Tests`.c) }

    @Test
    func `always fits every subject and never fits none`() {
        #expect(Subject.all.allSatisfy { Value.always($0) })
        #expect(!Subject.all.contains { Value.never($0) })
    }

    @Test
    func `an atom follows its fact`() {
        #expect(Subject.all.allSatisfy { Self.a($0) == $0.a })
    }

    @Test
    func `all, any and not follow their parts`() {
        let formula = Value.any([.all([Self.a, .not(Self.b)]), Self.c])
        #expect(Subject.all.allSatisfy { formula($0) == (($0.a && !$0.b) || $0.c) })
    }

    @Test
    func `reasons name the facts that made it fit, once each, in order`() {
        let subject = Subject(a: true, b: false, c: true)
        let formula = Value.all([Self.c, .any([Self.b, Self.a, Self.c]), .not(Self.b)])
        #expect(formula.reasons(subject) == ["c", "a"])
        #expect(Value.always.reasons(subject) == [])
        #expect(Self.b.reasons(subject) == nil)
    }
}
