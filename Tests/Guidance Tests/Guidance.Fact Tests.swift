import Guidance
import Testing

extension `Guidance Tests` {
    @Suite
    struct Fact {
        typealias Subject = `Guidance Tests`.Subject

        @Test
        func `two facts are equal when their names are`() {
            let first = Guidance.Fact<Subject>("a", test: Predicate { $0.a })
            let second = Guidance.Fact<Subject>("a", test: Predicate { $0.b })
            let third = Guidance.Fact<Subject>("b", test: Predicate { $0.a })
            #expect(first == second)
            #expect(first.hashValue == second.hashValue)
            #expect(first != third)
        }
    }
}
