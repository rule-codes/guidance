extension Guidance {
    public struct Rule<Subject: Hashable & Sendable>: Sendable {
        public let id: String
        public let statement: String
        public let reason: String?
        public let basis: Basis
        public let fix: String?
        public let check: Check
        public let examples: [Example]
        private let condition: @Sendable () -> Guidance.Condition<Subject>

        public init(
            _ id: String,
            statement: String,
            reason: String?,
            basis: Basis,
            fix: String?,
            applies: @autoclosure @escaping @Sendable () -> Guidance.Condition<Subject>,
            check: Check,
            examples: [Example]
        ) {
            self.id = id
            self.statement = statement
            self.reason = reason
            self.basis = basis
            self.fix = fix
            self.condition = applies
            self.check = check
            self.examples = examples
        }
    }
}

extension Guidance.Rule {
    public var applies: Guidance.Condition<Subject> { condition() }

    public var isShownBefore: Bool {
        switch check {
        case .none, .detector(_, repair: .expensive): true
        case .detector(_, repair: .cheap): false
        }
    }

    public func message(_ found: String? = nil, here: String? = nil, fix: String? = nil) -> String {
        let source = if case .judgement(let citation?) = basis { " [\(citation)]" } else { "" }
        let repair = (fix ?? self.fix).map { "Fix: \($0)" }
        let body = [found, statement, reason, here, repair].compactMap(\.self).joined(separator: " ")
        return "[\(id)]\(source): \(body)"
    }
}
