import RoutingKit

Same(
    make: Request.init,
    show: \.text,
    causes: [],
    operations: [
        ("route", { $0.answers(caseInsensitive: false) }),
        ("route without regard to case", { $0.answers(caseInsensitive: true) }),
        ("set the parameters", { $0.decoded() }),
        ("write the routes", { $0.written() }),
    ]
).run()
