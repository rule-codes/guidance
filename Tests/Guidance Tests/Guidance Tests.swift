import Guidance

enum `Guidance Tests` {}

extension `Guidance Tests` {
    struct Subject: Hashable {
        let a: Bool
        let b: Bool
        let c: Bool

        static let all: [Self] = (0..<8).map { bits in
            Self(a: bits & 1 != 0, b: bits & 2 != 0, c: bits & 4 != 0)
        }
    }

    static var a: Guidance.Fact<Subject> { Guidance.Fact<Subject>("a", test: Predicate { $0.a }) }
    static var b: Guidance.Fact<Subject> { Guidance.Fact<Subject>("b", test: Predicate { $0.b }) }
    static var c: Guidance.Fact<Subject> { Guidance.Fact<Subject>("c", test: Predicate { $0.c }) }
}
