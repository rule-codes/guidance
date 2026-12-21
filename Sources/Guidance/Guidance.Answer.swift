public import Cardinal
public import JSON
public import JSON_Macros

extension Guidance {
    @Coded
    public struct Answer: Hashable, Sendable, JSON.Coded {
        public let parts: [Guidance.Fitting]
        public let past: Cardinal

        public init(parts: [Guidance.Fitting], past: Cardinal) {
            self.parts = parts
            self.past = past
        }
    }
}

extension Guidance.Answer {
    public init<Subject>(_ parts: [Guidance.Part<Subject>], subject: Subject, bound: Guidance.Bound) {
        var fitting: [Guidance.Fitting] = []
        fitting.reserveCapacity(parts.count)
        var past = Cardinal.zero
        var bytes = Cardinal.zero
        for part in parts {
            guard let facts = part.condition.reasons(subject) else { continue }
            guard past == .zero else {
                past += .one
                continue
            }
            let text = part.read()
            let size = Cardinal(UInt(text.utf8.count))
            guard bytes + size <= bound.bytes else {
                past += .one
                continue
            }
            bytes += size
            fitting.append(Guidance.Fitting(id: part.id, text: text, facts: facts))
        }
        self.init(parts: fitting, past: past)
    }
}
