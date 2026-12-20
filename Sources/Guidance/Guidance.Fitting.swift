public import JSON
public import JSON_Macros

extension Guidance {
    @Coded
    public struct Fitting: Hashable, Sendable, JSON.Coded {
        public let id: String
        public let text: String
        public let facts: [String]

        public init(id: String, text: String, facts: [String]) {
            self.id = id
            self.text = text
            self.facts = facts
        }
    }
}
