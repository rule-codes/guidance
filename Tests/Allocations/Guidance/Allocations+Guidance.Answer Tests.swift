#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import Guidance
    import Testing

    extension Allocations {
        static let bound = Guidance.Bound(bytes: Cardinal(UInt(1_024)))

        @inline(never)
        static func parts() -> [Guidance.Part<Swift.Int>] {
            [
                Guidance.Part("one", condition: .always, text: "One.\n"),
                Guidance.Part("two", condition: .always, text: "Two.\n"),
            ]
        }

        @Test
        func `Guidance.Answer.init(_:subject:bound:) holds the fitting parts in one array`() {
            let parts = Self.parts()
            // CEILING: The answer's parts are one array buffer; each text, id and fact name is shared, not copied.
            Self.record("Guidance.Answer.init(_:subject:bound:)", expected: 1) {
                Benchmark.consume(Guidance.Answer(parts, subject: 1, bound: Self.bound))
            }
        }
    }
#endif
