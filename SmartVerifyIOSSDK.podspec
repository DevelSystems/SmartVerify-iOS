Pod::Spec.new do |s|
  s.name         = "SmartVerifyIOSSDK"
  s.version      = "1.1.5"
  s.summary      = "SmartVerify SDK for iOS"
  s.description  = "SmartVerify SDK for iOS"
  s.homepage     = "https://github.com/DevelSystems/SmartVerify-iOS"
  s.license      = { :type => "MIT", :file => "LICENSE" }
  s.author       = { "SmartId" => "jramirez@smartidsuite.ai" }

  s.platform      = :ios, "13.0"
  s.swift_version = "6.2"

  s.source        = { :git => "https://github.com/ecardonads/SmartVerify-IOS.git", :tag => "#{s.version}" }

  s.vendored_frameworks = 'SmartVerifyIOSSDK.xcframework', 'FaceSdk.xcframework'
end
