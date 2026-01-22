SmartVerify
===============


Install into your project:


- Add the following to your project dependencies using Swift Package Manager, make sure to point to the branch designed for your business. 

```bash
https://github.com/DevelSystems/SmartVerify-iOS
```
## Requirements

- iOS 13.0+
- Xcode 14+
- Swift 5.9+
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
