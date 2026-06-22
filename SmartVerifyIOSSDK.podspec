Pod::Spec.new do |s|
  s.name         = "SmartVerifyIOSSDK"
  s.version      = "1.2.0"
  s.summary      = "SmartVerify SDK for iOS"
  s.description  = "SmartVerify SDK for iOS"
  s.homepage     = "https://github.com/DevelSystems/SmartVerify-iOS"
  s.license      = { :type => "MIT", :file => "LICENSE" }
  s.author       = { "SmartId" => "jramirez@smartidsuite.ai" }

  s.platform     = :ios, "13.0"
  s.swift_version = "5.9"

  s.source = {
    :http => "https://github.com/DevelSystems/SmartVerify-iOS/releases/download/1.2.0/SmartVerifyIOSSDK.xcframework.zip"
  }

  s.vendored_frameworks = "SmartVerifyIOSSDK.xcframework"
end
