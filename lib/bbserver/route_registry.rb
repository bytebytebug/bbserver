# frozen_string_literal: true

module BBServer
  class RouteRegistry
    def initialize
      @routes = []
      @middlewares = []
    end

    def use(&block)
      @middlewares << block
    end

    def any
      route = Route.new(method: nil, path: nil, middlewares: @middlewares.dup, any: true)
      @routes << route
      route
    end

    def has_any?
      @routes.any?(&:any?)
    end

    def get_any
      @routes.find(&:any?)
    end

    [:get, :post, :put, :delete, :patch, :head, :options].each do |http_verb|
      define_method(http_verb) do |path|
        raise RuntimeError, "Cannot register routes after ANY handler" if has_any?
        route = Route.new(method: http_verb.to_s.upcase, path: path, middlewares: @middlewares.dup)
        @routes << route
        route
      end
    end

    def find(path)
      @routes.find { |r| r.path == path }
    end

    def length
      @routes.length
    end

    def list
      @routes
    end
  end
end
