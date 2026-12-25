import Logging

extension TrieRouter {

    public struct Configuration: Sendable {
        public let isCaseInsensitive: Bool

        public init(isCaseInsensitive: Bool = false) {
            self.isCaseInsensitive = isCaseInsensitive
        }
    }
}

extension TrieRouter.Configuration {
    public static var caseInsensitive: Self { .init(isCaseInsensitive: true) }
}
