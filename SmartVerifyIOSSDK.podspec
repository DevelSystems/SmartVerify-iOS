Pod::Spec.new do |s|
  s.name         = "SmartVerifyIOSSDK"
  s.version      = "1.2.5"
  s.summary      = "SmartVerify SDK for iOS"
  s.description  = "SmartVerify SDK for iOS"
  s.homepage     = "https://github.com/DevelSystems/SmartVerify-iOS"
  s.license      = { :type => "MIT", :file => "LICENSE" }
  s.author       = { "SmartId" => "jramirez@smartidsuite.ai" }

  s.platform     = :ios, "14.0"
  s.swift_version = "5.9"

  s.source = {
    :http => "https://github.com/DevelSystems/SmartVerify-iOS/releases/download/#{s.version}/SmartVerifyIOSSDK.xcframework.zip"
  }

  s.vendored_frameworks = "SmartVerifyIOSSDK.xcframework"

  # FaceSdk.framework lives inside SmartVerifyIOSSDK.framework/Frameworks/.
  # CocoaPods' [CP] Embed Pods Frameworks script signs only the outer framework,
  # leaving the nested FaceSdk unsigned — which crashes dyld at launch.
  # This phase runs with :any so it executes AFTER [CP] Embed Pods Frameworks,
  # signs FaceSdk in the app bundle with the consumer's real identity, and
  # re-signs the outer framework so its CodeResources hash reflects FaceSdk.
  s.script_phase = {
    :name               => "Sign FaceSdk embedded in SmartVerifyIOSSDK",
    :execution_position => :any,
    :shell_path         => "/bin/sh",
    :script             => <<~SHELL
      set -e

      if [ "${CODE_SIGNING_ALLOWED:-NO}" != "YES" ]; then exit 0; fi
      if [ -z "${EXPANDED_CODE_SIGN_IDENTITY:-}" ];  then exit 0; fi

      FW_ROOT="${TARGET_BUILD_DIR}/${FRAMEWORKS_FOLDER_PATH}/SmartVerifyIOSSDK.framework"
      FACESDK_FW="$FW_ROOT/Frameworks/FaceSdk.framework"

      if [ ! -d "$FACESDK_FW" ]; then
        echo "SmartVerifyIOSSDK: FaceSdk.framework not found at $FACESDK_FW — skipping"
        exit 0
      fi

      echo "SmartVerifyIOSSDK: signing nested FaceSdk.framework"
      codesign --force \
               --sign "${EXPANDED_CODE_SIGN_IDENTITY}" \
               --preserve-metadata=identifier,entitlements,flags \
               --timestamp=none \
               "$FACESDK_FW"

      echo "SmartVerifyIOSSDK: re-signing SmartVerifyIOSSDK.framework"
      codesign --force \
               --sign "${EXPANDED_CODE_SIGN_IDENTITY}" \
               --preserve-metadata=identifier,entitlements,flags \
               --timestamp=none \
               "$FW_ROOT"
    SHELL
  }
end
