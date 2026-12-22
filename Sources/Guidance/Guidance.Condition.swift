extension Guidance {
    public indirect enum Condition<Subject> {
        case always
        case holds(Guidance.Fact<Subject>)
        case all([Self])
        case any([Self])
        case not(Self)
    }
}

extension Guidance.Condition {
    public func callAsFunction(_ subject: Subject) -> Bool {
        switch self {
        case .always: true
        case .holds(let fact): fact(subject)
        case .all(let conditions): conditions.allSatisfy { $0(subject) }
        case .any(let conditions): conditions.contains { $0(subject) }
        case .not(let condition): !condition(subject)
        }
    }

    public func reasons(_ subject: Subject) -> [String]? {
        guard self(subject) else { return nil }
        var names: [String] = []
        collect(subject, into: &names)
        return names
    }

    private func collect(_ subject: Subject, into names: inout [String]) {
        switch self {
        case .always, .not:
            return

        case .holds(let fact):
            if !names.contains(fact.name) { names.append(fact.name) }

        case .all(let conditions):
            for condition in conditions { condition.collect(subject, into: &names) }

        case .any(let conditions):
            for condition in conditions where condition(subject) { condition.collect(subject, into: &names) }
        }
    }
}

extension Guidance.Condition: Swift.Equatable where Subject: Swift.Equatable {}
extension Guidance.Condition: Swift.Hashable where Subject: Swift.Hashable {}
