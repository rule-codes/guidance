extension Guidance {
    public struct Fact<Subject> {
        public let name: String
        public let test: Predicate<Subject>

        public init(_ name: String, test: Predicate<Subject>) {
            self.name = name
            self.test = test
        }
    }
}

extension Guidance.Fact {
    public func callAsFunction(_ subject: Subject) -> Bool {
        test(subject)
    }
}

extension Guidance.Fact: Equatable {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.name == rhs.name
    }
}

extension Guidance.Fact: Hashable {
    public func hash(into hasher: inout Hasher) {
        hasher.combine(name)
    }
}
