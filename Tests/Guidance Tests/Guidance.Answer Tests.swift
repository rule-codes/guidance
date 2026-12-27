import Cardinal
import Guidance
import JSON
import Testing

extension `Guidance Tests` {
    @Suite
    struct Answer {
        typealias Subject = `Guidance Tests`.Subject
        typealias Part = Guidance.Part<Subject>

        static let subject = Subject(a: true, b: false, c: true)
        static let wide = Guidance.Bound(bytes: 1_048_576)

        static var parts: [Part] {
            [
                Part("one", condition: .holds(`Guidance Tests`.a), text: "One.\n"),
                Part("two", condition: .holds(`Guidance Tests`.b), text: "Two.\n"),
                Part("three", condition: .always, text: "Three.\n"),
                Part("four", condition: .any([.holds(`Guidance Tests`.b), .holds(`Guidance Tests`.c)]), text: "Four.\n"),
            ]
        }

        @Test
        func `the same parts and subject give the same answer`() {
            let first = Guidance.Answer(Self.parts, subject: Self.subject, bound: Self.wide)
            let second = Guidance.Answer(Self.parts, subject: Self.subject, bound: Self.wide)
            #expect(first == second)
        }

        @Test
        func `the answer keeps the declared order and names the reasons`() {
            let answer = Guidance.Answer(Self.parts, subject: Self.subject, bound: Self.wide)
            #expect(answer.parts.map(\.id) == ["one", "three", "four"])
            #expect(answer.parts.map(\.facts) == [["a"], [], ["c"]])
            #expect(answer.past == 0)
        }

        @Test
        func `a text is given byte for byte`() {
            let text = "e\u{301} \r\n\t\u{1F600}  \n"
            let answer = Guidance.Answer([Part("x", condition: .always, text: text)], subject: Self.subject, bound: Self.wide)
            #expect(answer.parts.map { Array($0.text.utf8) } == [Array(text.utf8)])
        }

        @Test
        func `a part past the bound is counted and never cut`() {
            let exact = Guidance.Answer(Self.parts, subject: Self.subject, bound: Guidance.Bound(bytes: 12))
            #expect(exact.parts.map(\.id) == ["one", "three"])
            #expect(exact.parts.map(\.text) == ["One.\n", "Three.\n"])
            #expect(exact.past == 1)
            let narrow = Guidance.Answer(Self.parts, subject: Self.subject, bound: Guidance.Bound(bytes: 11))
            #expect(narrow.parts.map(\.id) == ["one"])
            #expect(narrow.past == 2)
            let none = Guidance.Answer(Self.parts, subject: Self.subject, bound: Guidance.Bound(bytes: 0))
            #expect(none.parts.isEmpty)
            #expect(none.past == 3)
        }

        @Test
        func `the largest bound holds every part`() {
            let answer = Guidance.Answer(Self.parts, subject: Self.subject, bound: Guidance.Bound(bytes: .max))
            #expect(answer.parts.map(\.id) == ["one", "three", "four"])
            #expect(answer.past == 0)
        }

        @Test
        func `a text is read only when its part fits within the bound`() {
            var read: [String] = []
            let parts = ["one", "two", "three"].map { id in
                Part(id, condition: id == "two" ? .not(.always) : .always) {
                    read.append(id)
                    return "Text."
                }
            }
            _ = Guidance.Answer(parts, subject: Self.subject, bound: Guidance.Bound(bytes: 3))
            #expect(read == ["one"])
            _ = Guidance.Answer(parts, subject: Self.subject, bound: Self.wide)
            #expect(read == ["one", "one", "three"])
        }

        @Test
        func `the JSON form reads back as the same answer`() throws {
            let answer = Guidance.Answer(Self.parts, subject: Self.subject, bound: Guidance.Bound(bytes: 12))
            #expect(try Guidance.Answer(json: answer.json) == answer)
            let text = #"{"parts":[{"id":"one","text":"One.\n","facts":["a"]}],"past":2}"#
            #expect(
                try Guidance.Answer(jsonString: text)
                    == Guidance.Answer(parts: [Guidance.Fitting(id: "one", text: "One.\n", facts: ["a"])], past: 2)
            )
        }
    }
}
