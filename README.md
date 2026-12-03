# Adobe Experience Platform Consent Collection Mobile Extension

[![SPM](https://img.shields.io/github/v/release/adobe/aepsdk-edgeconsent-ios?label=SPM&logo=apple&logoColor=white&color=orange)](https://github.com/adobe/aepsdk-edgeconsent-ios/releases) 
[![CircleCI](https://img.shields.io/circleci/project/github/adobe/aepsdk-edgeconsent-ios/main.svg?logo=circleci&label=Build)](https://circleci.com/gh/adobe/workflows/aepsdk-edgeconsent-ios) 
[![Code Coverage](https://img.shields.io/codecov/c/github/adobe/aepsdk-edgeconsent-ios/main.svg?logo=codecov&label=Coverage)](https://codecov.io/gh/adobe/aepsdk-edgeconsent-ios/branch/main)

## About this project

The AEP Consent Collection mobile extension enables consent preferences collection from the mobile application when using the [Adobe Experience Platform SDK](https://developer.adobe.com/client-sdks) and the Edge Network extension.

## Requirements
- Xcode 15.3 (or newer)
- Swift 5.10 (or newer)

## Installation

AEPEdgeConsent is distributed through Swift Package Manager and as an XCFramework. CocoaPods is no longer supported.

### [Swift Package Manager](https://github.com/apple/swift-package-manager)

To add the AEPEdgeConsent Package to your application, from the Xcode menu select:

`File > Add Packages...`

> **Note** 
>  The menu options may vary depending on the version of Xcode being used.

Enter the URL for the AEPEdgeConsent package repository: `https://github.com/adobe/aepsdk-edgeconsent-ios.git`.

When prompted, make sure you change the branch to `main`. (Once the repo is public, we will reference specific tags/versions instead of a branch)

Alternatively, if your project has a `Package.swift` file, you can add AEPEdgeConsent directly to your dependencies:

```
dependencies: [
    .package(url: "https://github.com/adobe/aepsdk-edgeconsent-ios.git", .upToNextMajor(from: "5.0.0"))
],
targets: [
    .target(name: "YourTarget",
            dependencies: ["AEPEdgeConsent"],
            path: "your/path")    
]
```

### Binaries

To generate an `AEPEdgeConsent.xcframework`, run the following command:

```ruby
$ make archive
```

This generates the xcframework under the `build` folder. Drag and drop all the `.xcframeworks` to your app target in Xcode.

## Development

The project uses Swift Package Manager only.

| Path | Purpose |
| --- | --- |
| `Package.swift` | The shipped `AEPEdgeConsent` library |
| `TestApps/AEPEdgeConsentSPMTests/AEPEdgeConsentSPMTests.xcodeproj` | Unit and functional tests. Uses this checkout as a local package and resolves AEPCore, AEPEdge, AEPEdgeIdentity and [AEPTestUtils](https://github.com/adobe/aepsdk-testutils-ios) by URL |
| `TestApps/AEPEdgeConsentTestApp.xcodeproj` | Sample apps (`TestApp`, `TestAppObjC`, `TestApptvOS`) |
| `AEPEdgeConsent.xcodeproj` | Framework target used only to build the release XCFramework |

To try local changes of another AEP package, drag its folder into the open project in Xcode (local package override). Do not commit that change.

#### Open the projects

~~~
make open-tests   # test project
make open-app     # sample apps
make open         # framework project (downloads the core XCFrameworks into .deps first)
~~~

#### Command line integration

| Command | What it does |
| --- | --- |
| `make test` | Unit and functional tests on iOS and tvOS |
| `make unit-test-ios`, `make functional-test-ios`, `make unit-test-tvos`, `make functional-test-tvos` | One test suite |
| `make build-sample-apps` | Builds every sample app |
| `make archive` | Builds `AEPEdgeConsent.xcframework` against the released core XCFrameworks (`make setup-deps`) |
| `make test-SPM-integration` | Builds a package that depends on this checkout |
| `make build-swift6`, `make test-swift6-consumer` | Swift 6 language mode build and Swift 6 consumer |
| `make build-min-toolchain` | Builds the package with the active toolchain (CI runs it on Xcode 15.4) |
| `make check-test-setup` | Checks that tests stay out of `Package.swift` and the framework project matches it |
| `make lint` | Runs SwiftLint (`brew install swiftlint`) |

### Kept until aepsdk-commons is fixed
The GitHub workflows (`build-and-test.yml`, `release.yml`, `update-versions.yml`) call the shared [aepsdk-commons](https://github.com/adobe/aepsdk-commons) workflows, which still run CocoaPods steps. Until those steps become optional, this repository keeps a stub `Gemfile` (for `bundle install`) and the no-op `make ci-pod-install` and `make test-podspec` targets. CocoaPods is not used anywhere else.

## Related Projects

| Project                                                      | Description                                                  |
| ------------------------------------------------------------ | ------------------------------------------------------------ |
| [AEPCore Extensions](https://github.com/adobe/aepsdk-core-ios) | The AEPCore and AEPServices represent the foundation of the Adobe Experience Platform SDK. |
| [AEPEdge Extension](https://github.com/adobe/aepsdk-edge-ios) | The AEPEdge extension allows you to send data to the Adobe Experience Platform (AEP) from a mobile application. |
| [AEPEdgeIdentity Extension](https://github.com/adobe/aepsdk-edgeidentity-ios) | The AEPEdgeIdentity enables handling of user identity data from a mobile app when using the AEPEdge extension. |
| [AEP SDK Sample App for iOS](https://github.com/adobe/aepsdk-sample-app-ios) | Contains iOS sample apps for the AEP SDK. Apps are provided for both Objective-C and Swift implementations. |
| [AEP SDK Sample App for Android](https://github.com/adobe/aepsdk-sample-app-android) | Contains Android sample app for the AEP SDK.                 |
## Contributing

Contributions are welcomed! Read the [Contributing Guide](./.github/CONTRIBUTING.md) for more information.

## Licensing

This project is licensed under the Apache V2 License. See [LICENSE](LICENSE) for more information.
