import RoutingKit

/// One table of routes and the paths that are looked up in it.
struct Request {
    let routes: [String]
    let paths: [[String]]

    init(_ random: inout Random) {
        var routes: [String] = []
        for _ in 0..<random.number(1...6) {
            var components: [String] = []
            let length = random.number(1...4)
            for depth in 0..<length {
                // One name for each depth: two names at one place end the process, in the original too.
                var kinds = [
                    "users", "Posts", "a", "b", ":p\(depth)", "*", ":{x\(depth)}.json", ":a-{y\(depth)}",
                    ":{m\(depth)}.{n\(depth)}", ":pre{q\(depth)}post", "é",
                ]
                // A catch-all is the last component.
                if depth == length - 1 { kinds.append("**") }
                components.append(random.pick(kinds))
            }
            routes.append(components.joined(separator: "/"))
        }
        self.routes = routes

        let segments = [
            "users", "USERS", "Posts", "a", "b", "c", "1", "file.json", "x.y.z", "a-7", "a-", "prefixpost", "preXpost",
            ".json", ".", "", "é", "É", "caf%C3%A9", "%41", "%2F", "%2f", "%", "%4", "%zz", "%%41", "%FF", "%C3",
            "%00", "a%20b.json", "+", "%25", "a b",
        ]
        var paths: [[String]] = []
        for _ in 0..<random.number(1...4) {
            var path: [String] = []
            for _ in 0..<random.number(0...5) { path.append(random.pick(segments)) }
            paths.append(path)
        }
        self.paths = paths
    }

    var text: String { "routes \(routes), paths \(paths)" }

    func answers(caseInsensitive: Bool) -> String {
        var builder = TrieRouterBuilder<Int>(config: .init(isCaseInsensitive: caseInsensitive))
        for (index, route) in routes.enumerated() { builder.register(index, at: route.pathComponents) }
        let router = builder.build()
        return paths.map { path in
            var parameters = Parameters()
            let output = router.route(path: path, parameters: &parameters)
            return "\(path) gives \(output.map { "\($0)" } ?? "nothing") with \(Self.show(parameters))"
        }.joined(separator: "\n")
    }

    func decoded() -> String {
        paths.map { path in
            var parameters = Parameters()
            for (index, segment) in path.enumerated() { parameters.set("p\(index)", to: segment) }
            parameters.setCatchall(matched: path)
            return Self.show(parameters) + " as numbers \((0..<path.count).map { parameters.get("p\($0)", as: Int.self) })"
        }.joined(separator: "\n")
    }

    func written() -> String {
        routes.map { route in
            let components = route.pathComponents
            return "\(components.string) from \(components.map { "\($0)".debugDescription }) \(components)"
        }.joined(separator: "\n")
    }

    static func show(_ parameters: Parameters) -> String {
        let named = parameters.allNames.sorted().map { "\($0)=\(parameters.get($0).debugDescription)" }
        return "\(named) and \(parameters.getCatchall().map(\.debugDescription))"
    }
}
