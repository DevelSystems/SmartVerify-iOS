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
      url: "https://github.com/DevelSystems/SmartVerify-iOS/releases/download/1.2.0/SmartVerifyIOSSDK.xcframework.zip",
      checksum: "9e83fef0579a6575d88012972af20c8ff8ea25582d5279448580a46075f86c5c"
    )
  ]
)
