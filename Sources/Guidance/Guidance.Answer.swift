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
        var room = bound.bytes
        for part in parts {
            guard let facts = part.condition.reasons(subject) else { continue }
            guard past == .zero else {
                past = past.add.saturating(.one)
                continue
            }
            let text = part.read()
            let size = Cardinal(UInt(text.utf8.count))
            do throws(Cardinal.Error) {
                room = try room.subtract.exact(size)
            } catch {
                past = past.add.saturating(.one)
                continue
            }
            fitting.append(Guidance.Fitting(id: part.id, text: text, facts: facts))
        }
        self.init(parts: fitting, past: past)
    }
}
