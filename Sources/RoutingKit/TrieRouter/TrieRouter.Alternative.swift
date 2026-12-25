import Logging

extension TrieRouter {
    @usableFromInline
    struct Alternative {
        let node: Node
        let index: Int
        let kind: Kind
        let parameterSnapshot: Parameters
    }
}
