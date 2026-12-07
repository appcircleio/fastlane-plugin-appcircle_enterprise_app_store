lib = File.expand_path("lib", __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'fastlane/plugin/appcircle_enterprise_app_store/version'

Gem::Specification.new do |spec|
  spec.name          = 'fastlane-plugin-appcircle_enterprise_app_store'
  spec.version       = Fastlane::AppcircleEnterpriseAppStore::VERSION
  spec.author        = 'appcircleio'
  spec.email         = 'cloud@appcircle.io'

  spec.summary       = 'Upload iOS and Android apps from CI/CD to your private enterprise mobile app store for in-house distribution.'
  spec.description   = 'Upload iOS (.ipa) and Android (.apk) apps from your CI/CD pipeline to Appcircle Enterprise App Store, your private mobile app store for in-house app distribution to employees.'
  spec.homepage      = "https://github.com/appcircleio/fastlane-plugin-appcircle_enterprise_app_store"
  spec.license       = "MIT"

  spec.files         = Dir["lib/**/*"] + %w(README.md LICENSE)
  spec.require_paths = ['lib']
  spec.metadata['rubygems_mfa_required'] = 'true'
  spec.required_ruby_version = '>= 2.6'

  # Don't add a dependency to fastlane or fastlane_re
  # since this would cause a circular dependency

  # spec.add_dependency 'your-dependency', '~> 1.0.0'
  spec.add_dependency("rest-client")
end
