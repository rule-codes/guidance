extension Logic.Formula {
    public func callAsFunction<Subject>(_ subject: Subject) -> Bool where Atom == Guidance.Fact<Subject> {
        let value: Bool? = self { fact in fact(subject) }
        return value == true
    }

    public func reasons<Subject>(_ subject: Subject) -> [String]? where Atom == Guidance.Fact<Subject> {
        guard self(subject) else { return nil }
        var names: [String] = []
        collect(subject, into: &names)
        return names
    }

    private func collect<Subject>(_ subject: Subject, into names: inout [String]) where Atom == Guidance.Fact<Subject> {
        switch self {
        case .atom(let fact):
            if !names.contains(fact.name) { names.append(fact.name) }

        case .not:
            return

        case .all(let formulas):
            for formula in formulas { formula.collect(subject, into: &names) }

        case .any(let formulas):
            for formula in formulas where formula(subject) { formula.collect(subject, into: &names) }
        }
    }
}
