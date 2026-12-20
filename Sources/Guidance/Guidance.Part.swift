extension Guidance {
    public struct Part<Subject> {
        public let id: String
        public let condition: Guidance.Condition<Subject>
        public let read: () -> String

        public init(_ id: String, condition: Guidance.Condition<Subject>, read: @escaping () -> String) {
            self.id = id
            self.condition = condition
            self.read = read
        }

        public init(_ id: String, condition: Guidance.Condition<Subject>, text: String) {
            self.init(id, condition: condition) { text }
        }
    }
}
