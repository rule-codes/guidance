extension Guidance.Rule {
    public struct Case: Hashable, Sendable {
        public let name: String
        public let citations: [String]?
        public let text: String

        public init(_ name: String, citing citations: [String]? = nil, _ text: String) {
            self.name = name
            self.citations = citations
            self.text = text
        }
    }
}

extension Guidance.Rule.Case {
    public func text(_ values: [String: String]) -> String {
        var filled = ""
        var rest = text[...]
        while let open = rest.firstIndex(of: "‹"), let close = rest[open...].firstIndex(of: "›") {
            let gap = String(rest[rest.index(after: open)..<close])
            filled += rest[..<open] + (values[gap] ?? "‹\(gap)›")
            rest = rest[rest.index(after: close)...]
        }
        return filled + rest
    }
}
