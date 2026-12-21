extension Guidance {
    public struct Part<Subject> {
        public let id: String
        public let condition: Guidance.Condition<Subject>
        let source: Source

        public init(_ id: String, condition: Guidance.Condition<Subject>, read: @escaping () -> String) {
            self.id = id
            self.condition = condition
            self.source = .read(read)
        }

        public init(_ id: String, condition: Guidance.Condition<Subject>, text: String) {
            self.id = id
            self.condition = condition
            self.source = .text(text)
        }
    }
}

extension Guidance.Part {
    public func read() -> String {
        switch source {
        case .text(let text): text
        case .read(let read): read()
        }
    }
}
