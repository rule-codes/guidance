extension Guidance.Rule.Example {
    public enum Outcome: Hashable, Sendable {
        case breach(Int)
        case passes
        case outside
        case missed(why: String)
    }
}
