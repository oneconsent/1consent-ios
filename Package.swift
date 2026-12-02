// swift-tools-version: 5.9
// 1Consent iOS SDK 0.1.4. Closed source; see LICENSE.
import PackageDescription

let package = Package(
    name: "OneConsent",
    platforms: [.iOS("16.4")],
    products: [.library(name: "OneConsent", targets: ["OneConsentPackage"])],
    targets: [
        .binaryTarget(name: "OneConsent", url: "https://github.com/oneconsent/1consent-ios/releases/download/0.1.4/OneConsent.xcframework.zip", checksum: "9bc85f6819d122777b5043ae6ade24cb3207662c256574e0fcb4cce3c41e24f4"),
        // Binary targets cannot declare linker settings; this target links what the static core needs.
        .target(
            name: "OneConsentPackage",
            dependencies: ["OneConsent"],
            path: "Sources/OneConsentPackage",
            resources: [.copy("PrivacyInfo.xcprivacy")],
            linkerSettings: [.linkedLibrary("c++"), .linkedLibrary("sqlite3")]
        ),
    ]
)
