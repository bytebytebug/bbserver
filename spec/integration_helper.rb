# frozen_string_literal: true

require "rack/test"
require "bbserver"

RSpec.configure do |config|
  config.include Rack::Test::Methods
end
