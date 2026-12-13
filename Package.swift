// swift-tools-version: 5.9
// 1Consent iOS SDK 0.1.7. Closed source; see LICENSE.
import PackageDescription

let package = Package(
    name: "OneConsent",
    platforms: [.iOS("16.4")],
    products: [.library(name: "OneConsent", targets: ["OneConsentPackage"])],
    targets: [
        .binaryTarget(name: "OneConsent", url: "https://github.com/oneconsent/1consent-ios/releases/download/0.1.7/OneConsent.xcframework.zip", checksum: "ccfda9102a42c16a68306025052acc2dd2a242f47c2636c11c01140dec332cfd"),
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
