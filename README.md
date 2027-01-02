# vapor-routing-kit

A fork of [vapor/routing-kit](https://github.com/vapor/routing-kit) 5.0.0-beta.3: its API over rule.codes' packages. Not affiliated with vapor.

The original is the work of vapor, under the MIT licence, and is available at the link above. Its code in this fork keeps that licence and its notice (`LICENSE-MIT`). rule.codes' own code is under the AGPL 3.0 only, so the package as a whole is under the AGPL 3.0 (`LICENSE`), or under the [commercial licence](https://rule.codes/licence), which is not on sale yet.

The API of Vapor's [RoutingKit](https://github.com/vapor/routing-kit) 5.0.0-beta.3, a beta, over rule.codes' [ietf-rfc-3986](https://github.com/rule-codes/ietf-rfc-3986) and the fork of [swift-log](https://github.com/rule-forks/swift-log).

Code that is written against Vapor's library builds against this one when its manifest changes the lines below. The module is still `RoutingKit`, and Vapor's own tests pass against it, unchanged.

| RoutingKit's name | What gives it here |
|---|---|
| Percent decoding in `Parameters` | `IETF.RFC.3986.percentDecodedText` of rule.codes' ietf-rfc-3986 |
| `Logger` | the fork of swift-log, as `Logging` |
| `indexed()` of swift-algorithms, used inside | nothing: swift-algorithms is taken out |
| The tree of `TrieRouter`, `PathComponent`, `Parameters` and the router protocols | Vapor's code |

```swift
// Vapor's package
.package(url: "https://github.com/vapor/routing-kit", from: "5.0.0-beta.3")
.product(name: "RoutingKit", package: "routing-kit")

// This fork
.package(url: "https://github.com/rule-forks/vapor-routing-kit", branch: "main")
.product(name: "RoutingKit", package: "vapor-routing-kit")
```

On Apple platforms the manifest also declares at least version 27 for each platform it builds for, because this package does:

```swift
platforms: [.macOS("27.0"), .iOS("27.0")]
```

SwiftPM names a package by the last part of its URL, so the `package:` name changes in every product the manifest takes from it. `Logger` stands in the API, so a manifest that also takes `https://github.com/apple/swift-log` names [its fork](https://github.com/rule-forks/swift-log) in its place, or sets a mirror for it, and SwiftPM fetches the fork:

```sh
swift package config set-mirror --original https://github.com/apple/swift-log --mirror https://github.com/rule-forks/swift-log
swift package config set-mirror --original https://github.com/apple/swift-log.git --mirror https://github.com/rule-forks/swift-log
```

Where another dependency still takes Vapor's RoutingKit, the root package sets the same two mirrors for it:

```sh
swift package config set-mirror --original https://github.com/vapor/routing-kit --mirror https://github.com/rule-forks/vapor-routing-kit
swift package config set-mirror --original https://github.com/vapor/routing-kit.git --mirror https://github.com/rule-forks/vapor-routing-kit
```

After setting a mirror, here or above, run `swift package update`: a `Package.resolved` written before keeps the original's commit, and SwiftPM builds that commit from the fork without a warning. This names the commit that was built:

```sh
swift package update
git -C .build/checkouts/vapor-routing-kit rev-parse HEAD
```

On Apple platforms a mirror helps only where the package that takes the original declares version 27 too: SwiftPM refuses a package that depends on one with a higher minimum version than its own. Most libraries declare a lower one, and such a library needs a fork of its own before it can stand beside this one there. Linux has no such limit.

Name the branch `main`: there are no version tags until rule.codes' packages have theirs. It takes Swift 6.4, and is checked on Linux and macOS at each push.

No rule.codes package depends on this one.

## What is kept from vapor/routing-kit

Vapor's `vapor` shows `PathComponent` and `Parameters` in its API, and rule.codes has no tree that matches paths at run time: its routes are typed.

- `Sources/RoutingKit/TrieRouter`: the tree of routes and the order in which it tries them.
- `Sources/RoutingKit/PathComponent.swift`: the parts of a route and how a text is read into them.
- `Sources/RoutingKit/Parameters.swift`: the captured values, a dictionary of text.
- `Sources/RoutingKit/Router.swift`: the protocol of a router.
- `Sources/RoutingKit/RouterBuilder.swift`: the protocol of its builder.
- `Sources/RoutingKit/Utilities/String+lastUTF8Range.swift`: the backwards search that partial parameters use.

`Tests/Same Input` gives this package and Vapor's the same routes and paths, made from a seed, and compares what comes out (`rule codes fork input`).

## Notice

The names, tests, documentation and the code marked above as Vapor's are Vapor's authors', under the MIT licence in `LICENSE-MIT`.

## License

- rule.codes' own code: the AGPL 3.0 only (`LICENSE`), or the [commercial licence](https://rule.codes/licence), which is not on sale yet.
- The original's code: the MIT licence (`LICENSE-MIT`).
