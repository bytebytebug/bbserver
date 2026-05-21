# frozen_string_literal: true

require "zeitwerk"

loader = Zeitwerk::Loader.for_gem

loader.inflector.inflect(
  "bbserver" => "BBServer"
)

loader.setup

module BBServer
end
