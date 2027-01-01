// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "google-youtube",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Google YouTube", targets: ["Google YouTube"]),
        .library(name: "Google YouTube HTTP Client", targets: ["Google YouTube HTTP Client"]),
        .library(name: "Google YouTube Test Support", targets: ["Google YouTube Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Google YouTube HTTP Client: Google's origins over http-client"),
        .trait(name: "Generator", description: "Google YouTube Generator: writes Sources/Google YouTube/Generated from the pinned description"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/google-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/google-protocol-buffers", branch: "main", traits: ["JSON"]),
        .package(
            url: "https://github.com/rule-codes/google-discovery",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(url: "https://github.com/rule-codes/command", branch: "main"),
        .package(url: "https://github.com/rule-codes/process", branch: "main"),
        .package(url: "https://github.com/rule-interfaces/google-identity", branch: "main"),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/operation", branch: "main", traits: [.defaults, "Walk"]),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Interface", "Form", "JSON", "Either", "Bearer", "Multipart"]),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["IETF_RFC_3339", "IETF_RFC_4648", "Macros"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["Macros", "IETF_RFC_3339", "IETF_RFC_4648"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax", "Map"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5646", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6750", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-8259", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
    ],
    targets: [
        .target(
            name: "Google YouTube Types",
            dependencies: [
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Google", package: "google-publications"),
                .product(name: "Google Protocol Buffers", package: "google-protocol-buffers"),
                .product(name: "Google Protocol Buffers JSON", package: "google-protocol-buffers"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Google YouTube",
            dependencies: [
                .target(name: "Google YouTube Types"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Google", package: "google-publications"),
                .product(name: "Google Identity", package: "google-identity"),
                .product(name: "Operation", package: "operation"),
                .product(name: "Interface", package: "interface"),
                .product(name: "Operation Walk", package: "operation"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "Form IETF RFC 4648", package: "form"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750"),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .target(
            name: "Google YouTube HTTP Client",
            dependencies: [
                .target(name: "Google YouTube"),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Google YouTube Test Support",
            dependencies: [
                .target(name: "Google YouTube"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Google Identity Test Support", package: "google-identity"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .executableTarget(
            name: "Google YouTube Generator",
            dependencies: [
                .product(name: "Google Discovery Command", package: "google-discovery", condition: .when(traits: ["Generator"])),
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"])),
                .product(name: "Command", package: "command", condition: .when(traits: ["Generator"])),
                .product(name: "Process", package: "process", condition: .when(traits: ["Generator"])),
                .product(name: "Process Current", package: "process", condition: .when(traits: ["Generator"])),
            ]
        ),
        .testTarget(
            name: "Google YouTube Tests",
            dependencies: [
                .target(name: "Google YouTube"),
                .product(name: "Google Identity", package: "google-identity"),
                .product(name: "Google Identity Test Support", package: "google-identity"),
                .target(name: "Google YouTube HTTP Client"),
                .target(name: "Google YouTube Test Support"),
                .product(name: "Interface", package: "interface"),
                .product(name: "Interface Test Support", package: "interface"),
                .product(name: "Operation Walk", package: "operation"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Coder", package: "coder"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
