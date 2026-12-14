// swift-tools-version: 5.9
// 1Consent iOS SDK 0.1.8. Closed source; see LICENSE.
import PackageDescription

let package = Package(
    name: "OneConsent",
    platforms: [.iOS("16.4")],
    products: [.library(name: "OneConsent", targets: ["OneConsentPackage"])],
    targets: [
        .binaryTarget(name: "OneConsent", url: "https://github.com/oneconsent/1consent-ios/releases/download/0.1.8/OneConsent.xcframework.zip", checksum: "7dd3b97cafa4b5e19e201c1a1df572192899ef097ae3f550e70d64da1d07bffd"),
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
