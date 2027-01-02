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
