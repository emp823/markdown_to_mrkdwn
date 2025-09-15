# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "markdown_to_mrkdwn"
  spec.version       = File.read(File.expand_path("lib/markdown_to_mrkdwn/version.rb", __dir__)).match(/VERSION = "(.*)"/)[1]
  spec.authors       = ["Erik Pearson"]
  spec.email         = ["emp823@icloud.com"]

  spec.summary       = "Convert Markdown to Slack mrkdwn"
  spec.description   = "Lightweight converter for common Markdown to Slack mrkdwn syntax with a simple CLI. No dependencies, fast conversion."
  spec.homepage      = "https://github.com/emp823/markdown_to_mrkdwn"
  spec.license       = "MIT"

  spec.required_ruby_version = ">= 3.1.0"

  spec.files         = Dir["lib/**/*.rb", "README.md", "LICENSE", "CHANGELOG.md", "bin/*"]
  spec.bindir        = "bin"
  spec.executables   = ["markdown_to_mrkdwn"]
  spec.require_paths = ["lib"]

  spec.metadata = {
    "bug_tracker_uri" => "#{spec.homepage}/issues",
    "changelog_uri" => "#{spec.homepage}/blob/main/CHANGELOG.md",
    "documentation_uri" => "https://rubydoc.info/gems/markdown_to_mrkdwn",
    "homepage_uri" => spec.homepage,
    "source_code_uri" => spec.homepage,
    "wiki_uri" => "#{spec.homepage}/wiki",
    "rubygems_mfa_required" => "true"
  }
end
