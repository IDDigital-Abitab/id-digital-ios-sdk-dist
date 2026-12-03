Pod::Spec.new do |spec|
  spec.name         = "IDDigitalSDK"
  spec.version      = "1.0.0"
  spec.summary      = "ID Digital iOS SDK"
  spec.homepage     = "https://github.com/alabama-solutions"
  spec.license      = { :type => "Commercial", :text => "Copyright © Alabama Solutions" }
  spec.author       = "Alabama Solutions"
  spec.source       = { :git => "git@github.com:IDDigital-Abitab/id-digital-ios-sdk-dist.git", :tag => "1.0.0" }
  spec.vendored_frameworks = "IDDigitalSDK.xcframework"
  spec.platform     = :ios, "15.0"
  
  spec.dependency "Factory", "~> 2.5.3"
  spec.dependency "Amplify", "~> 2.51.0"
  spec.dependency "AmplifyPlugins/AWSCognitoAuthPlugin", "~> 2.51.0"
  spec.dependency "FaceLiveness", "~> 1.4.2"
  spec.dependency "lottie-ios", "~> 4.5.2"
end
