// swift-tools-version: 5.9
import PackageDescription

let package = Package(
  name: "SmartVerifyIOSSDK",
  platforms: [
    .iOS(.v13)
  ],
  products: [
    .library(name: "SmartVerifyIOSSDK", targets: ["SmartVerifyIOSSDK"])
  ],
  targets: [
    .binaryTarget(
      name: "SmartVerifyIOSSDK",
      url: "https://github.com/DevelSystems/SmartVerify-iOS/releases/download/1.1.0/SmartVerifyIOSSDK.xcframework.zip",
      checksum: "7dcbeb7c63b6f6b9ed9dec67621906f96f292834148f22703ba3379aef4fe4fa"
    )
  ]
)
