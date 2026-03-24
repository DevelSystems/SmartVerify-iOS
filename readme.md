SmartVerify
===============


Install into your project:


- Add the following to your project dependencies using Swift Package Manager, make sure to point to the branch designed for your business. 

```bash
https://github.com/DevelSystems/SmartVerify-iOS
```

- Go to your application's Target.

- Go to the General tab.

- Scroll down to the Frameworks, Libraries, and Embedded Content section.

- Make sure both SmartVerifyIOSSDK and FaceSdk.xcframework are listed and configured as "Embed & Sign" (if apply)

- If any are missing, you need to expand the installed SmartVerifyIOSSDK dependency package and drag and drop into Frameworks, Libraries, and Embedded Content section.

## Requirements

- iOS 13.0+
- Xcode 14+
- Swift 6.2+
- Physical device required for biometric capture (camera access)

## Usage 

You can now import SmartVerify framework into your files.

## Permissions

Your application must include the following key in Info.plist:

<key>NSCameraUsageDescription</key>
<string>This app requires camera access for biometric verification.</string>

Without this permission, biometric capture will fail.

## Initialize

Initializes the SDK with your API key.
This method must be called before any biometric operation.

```bash
import SmartVerifyIOSSDK

do {
    try await SmartVerifySDK.shared.initialize(apiKey: "YOUR_API_KEY")
} catch {
    print("Initialization failed:", error)
}
```

## GetBiometricHash

Captures biometric data using the device camera and returns a biometric hash.

```bash
import SmartVerifyIOSSDK

do {
    let response = try await SmartVerifySDK.shared.getBiometricHash(
        from: self
    )

    print("Biometric hash:", response.biometricHash)
} catch {
    print("Biometric capture failed:", error)
}
```
