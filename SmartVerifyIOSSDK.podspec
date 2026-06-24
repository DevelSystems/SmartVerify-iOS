Pod::Spec.new do |s|
  s.name         = "SmartVerifyIOSSDK"
  s.version      = "1.2.3"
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

  # FaceSdk.framework is embedded inside SmartVerifyIOSSDK.framework/Frameworks/.
  # It ships unsigned so each consumer app can stamp it with its own identity.
  # This script pre-signs every slice of FaceSdk.framework found in the Pods
  # directory before the [CP] Embed Pods Frameworks phase copies them into the
  # app bundle — ensuring dyld accepts the signature at launch.
  s.script_phase = {
    :name               => "Sign FaceSdk embedded in SmartVerifyIOSSDK",
    :execution_position => :after_compile,
    :shell_path         => "/bin/sh",
    :script             => <<~SHELL
      set -e

      # Skip when code signing is not in play (simulator or explicitly disabled)
      if [ "${CODE_SIGNING_ALLOWED:-NO}" != "YES" ]; then exit 0; fi
      if [ -z "${EXPANDED_CODE_SIGN_IDENTITY:-}" ];  then exit 0; fi

      XCFW="${PODS_ROOT}/SmartVerifyIOSSDK/SmartVerifyIOSSDK.xcframework"
      if [ ! -d "$XCFW" ]; then exit 0; fi

      # Sign every FaceSdk.framework slice present (device + simulator)
      find "$XCFW" -name "FaceSdk.framework" 2>/dev/null | while read -r fw; do
        echo "SmartVerifyIOSSDK: signing $fw"
        codesign --force \
                 --sign "${EXPANDED_CODE_SIGN_IDENTITY}" \
                 --preserve-metadata=identifier,entitlements,flags \
                 --timestamp=none \
                 "$fw"
      done
    SHELL
  }
end
