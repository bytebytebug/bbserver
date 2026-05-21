# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path("lib", __dir__)
require "bbserver/version"

Gem::Specification.new do |spec|
  spec.name          = "bbserver"
  spec.version       = BBServer::VERSION
  spec.authors       = ["Juliano Soares da Silva"]
  spec.email         = ["bytebytebug@gmail.com"]

  spec.summary       = "An express-like HTTP server for Ruby."
  spec.description   = "A lightweight Rack-based web framework inspired by Express.js, designed for simplicity and speed."
  spec.homepage      = "https://github.com/bytebytebug/bbserver"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.0.0"

  spec.metadata["allowed_push_host"] = "https://rubygems.org"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/bytebytebug/bbserver"

  spec.files = Dir.glob("lib/**/*").select { |f| File.file?(f) } + %w[LICENSE README.md]
  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_dependency "zeitwerk", "~> 2.6"
  spec.add_dependency "rack", ">= 2.0"

  spec.add_development_dependency "rspec", "~> 3.0"
  spec.add_development_dependency "rack-test"
end
