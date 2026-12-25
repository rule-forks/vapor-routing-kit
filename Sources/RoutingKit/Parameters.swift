public import Logging

public struct Parameters: Sendable {
    private var values: [String: String]
    private var catchall: [String]

    public let logger: Logger

    public init() {
        self.init(nil)
    }

    public init(_ logger: Logger?) {
        self.values = [:]
        self.catchall = []
        self.logger = logger ?? .init(label: "codes.vapor.routingkit")
    }
}

extension Parameters {

    public var allNames: Set<String> { .init(self.values.keys) }

    public func get(_ name: String) -> String? {
        self.values[name]
    }

    public func get<T: LosslessStringConvertible>(_ name: String, as type: T.Type = T.self) -> T? {
        self.get(name).flatMap(T.init)
    }

    public mutating func set(_ name: String, to value: String?) {
        self.values[name] = value.map { $0.removingPercentEncoding ?? $0 }
    }

    public func getCatchall() -> [String] {
        self.catchall
    }

    public mutating func setCatchall(matched: [String]) {
        self.catchall = matched.map { $0.removingPercentEncoding ?? $0 }
    }
}
