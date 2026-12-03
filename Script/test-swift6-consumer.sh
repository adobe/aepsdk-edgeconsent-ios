#!/bin/bash
#
# Copyright 2026 Adobe. All rights reserved.
# This file is licensed to you under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License. You may obtain a copy
# of the License at http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software distributed under
# the License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR REPRESENTATIONS
# OF ANY KIND, either express or implied. See the License for the specific language
# governing permissions and limitations under the License.

# Builds a small Swift 6 package that uses this checkout of AEPEdgeConsent and calls the public
# completion handler API with a plain closure from @MainActor code.
# The completion is @preconcurrency @Sendable, so this must compile (warnings are fine).
# If it lost @Sendable, Swift 6 would infer main actor isolation and the app would crash at
# runtime when the SDK calls it on its own queue.

set -e

PROJECT_NAME=Swift6Consumer
WORK_DIR="build/$PROJECT_NAME"
DERIVED_DATA_PATH="${DERIVED_DATA_PATH:-$(pwd)/build/swift6-consumer}"

rm -rf "$WORK_DIR"
mkdir -p "$WORK_DIR/Sources/$PROJECT_NAME"
cd "$WORK_DIR"

cat > Package.swift <<MANIFEST
// swift-tools-version:6.0
import PackageDescription
let package = Package(
    name: "$PROJECT_NAME",
    platforms: [.iOS(.v15), .tvOS(.v15)],
    products: [.library(name: "$PROJECT_NAME", targets: ["$PROJECT_NAME"])],
    dependencies: [
        .package(url: "https://github.com/adobe/aepsdk-core-ios.git", branch: "ios-27"),
        .package(url: "https://github.com/adobe/aepsdk-edge-ios.git", branch: "ios-27"),
        .package(url: "https://github.com/adobe/aepsdk-edgeidentity-ios.git", branch: "ios-27"),
        .package(name: "aepsdk-edgeconsent-ios", path: "../../")
    ],
    targets: [
        .target(
            name: "$PROJECT_NAME",
            dependencies: [
                .product(name: "AEPCore", package: "aepsdk-core-ios"),
                .product(name: "AEPEdge", package: "aepsdk-edge-ios"),
                .product(name: "AEPEdgeIdentity", package: "aepsdk-edgeidentity-ios"),
                .product(name: "AEPEdgeConsent", package: "aepsdk-edgeconsent-ios")
            ],
            swiftSettings: [.swiftLanguageMode(.v6)])
    ]
)
MANIFEST

cat > Sources/$PROJECT_NAME/Swift6Consumer.swift <<'SOURCE'
import AEPCore
import AEPEdge
import AEPEdgeConsent
import AEPEdgeIdentity
import Foundation

@MainActor
final class Swift6Consumer {
    var status = ""

    func start() {
        MobileCore.registerExtensions([Identity.self, Edge.self, Consent.self]) {
            MobileCore.configureWith(appId: "appId")
        }
        Consent.update(with: ["consents": ["collect": ["val": "y"]]])
        Consent.getConsents { consents, error in
            let value = "\(consents?.count ?? 0) \(error?.localizedDescription ?? "")"
            Task { @MainActor in self.status = value }
        }
    }
}
SOURCE

for platform in "iOS Simulator" "tvOS Simulator"; do
    echo "############# Swift 6 consumer: $platform ###############"
    xcodebuild build -scheme $PROJECT_NAME -destination "generic/platform=$platform" -derivedDataPath "$DERIVED_DATA_PATH"
done

cd ../..
rm -rf "$WORK_DIR"
