public import Cardinal

extension Guidance.Rule.Example {
    public enum Outcome: Hashable, Sendable {
        case breach(Cardinal)
        case passes
        case outside
        case missed(why: String)
    }
}
