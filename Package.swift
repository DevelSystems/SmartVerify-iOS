// swift-tools-version: 6.2
import PackageDescription

let package = Package(
  name: "SmartVerifyIOSSDK",
  platforms: [
    .iOS(.v13)
  ],
  products: [
    .library(
      name: "SmartVerifyIOSSDK",
      targets: ["SmartVerifyIOSSDK", "FaceSdk"]
    ),
  ],
  targets: [
    .binaryTarget(
      name: "SmartVerifyIOSSDK",
      url: "https://github.com/DevelSystems/SmartVerify-iOS/releases/download/1.1.5/SmartVerifyIOSSDK.xcframework.zip",
      checksum: "a5001b6b0686728591116b584d5948e4f6f5fc100f49c2f9f638f9ff04c5d06b"
    ),
    .binaryTarget(
      name: "FaceSdk",
      url: "https://github.com/DevelSystems/SmartVerify-iOS/releases/download/1.1.5/FaceSdk.xcframework.zip",
      checksum: "dbf17fde3e782bd19609a69b83b242764d008de4a448a15f06c7f376ef415a17"
    )
  ]
)