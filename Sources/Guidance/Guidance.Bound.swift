public import Cardinal

extension Guidance {
    public struct Bound: Hashable, Sendable {
        public let bytes: Cardinal

        public init(bytes: Cardinal) {
            self.bytes = bytes
        }
    }
}
