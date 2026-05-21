# frozen_string_literal: true

module BBServer
  class RouteRegistry
    attr_reader :routes

    def initialize
      @routes = []
    end

    def get(path, &block)
      @routes << { method: "GET", path: path, handler: block }
    end

    def list
      @routes
    end

    def length
      @routes.length
    end
  end
end
