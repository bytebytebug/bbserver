# frozen_string_literal: true

module BBServer
  class ServerContext
    attr_reader :routes

    def initialize
      @routes = BBServer::RouteRegistry.new
    end

    def set_routes(routes)
      raise RouteConfigurationError, "Any handler is required" unless routes.has_any?
      @routes = routes
    end
  end
end
