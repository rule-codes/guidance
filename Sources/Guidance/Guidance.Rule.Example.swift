extension Guidance.Rule {
    public struct Example: Hashable, Sendable {
        public let name: String
        public let path: String
        public let source: String
        public let outcome: Outcome
    }
}

extension Guidance.Rule.Example {
    public var isMissed: Bool {
        if case .missed = outcome { true } else { false }
    }

    public static func breach(_ name: String, at path: String, count: Int = 1, _ source: String) -> Self {
        Self(name: name, path: path, source: source, outcome: .breach(count))
    }

    public static func passes(_ name: String, at path: String, _ source: String) -> Self {
        Self(name: name, path: path, source: source, outcome: .passes)
    }

    public static func outside(_ name: String, at path: String, _ source: String) -> Self {
        Self(name: name, path: path, source: source, outcome: .outside)
    }

    public static func missed(_ name: String, at path: String, why: String, _ source: String) -> Self {
        Self(name: name, path: path, source: source, outcome: .missed(why: why))
    }
}
