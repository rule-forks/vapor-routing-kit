import Logging

extension TrieRouter.Alternative {
    enum Kind {
        case wildcard(String, TrieRouter.Node.Wildcard)
        case partial(TrieRouter.Node.PartialMatch)
    }
}
