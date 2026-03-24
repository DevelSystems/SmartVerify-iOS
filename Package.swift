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
      url: "https://github.com/DevelSystems/SmartVerify-iOS/releases/download/1.1.4/SmartVerifyIOSSDK.xcframework.zip",
      checksum: "fc98f5bca917401cfc6db5a309dfee127796f618d20a8607bbfaa00bec97ad2a"
    ),
    .binaryTarget(
      name: "FaceSdk",
      url: "https://github.com/DevelSystems/SmartVerify-iOS/releases/download/1.1.4/FaceSdk.xcframework.zip",
      checksum: "dbf17fde3e782bd19609a69b83b242764d008de4a448a15f06c7f376ef415a17"
    )
  ]
)