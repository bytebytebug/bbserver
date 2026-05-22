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

    def get(path)
      raise_if_any_registered
      register_route(:GET, path)
    end

    def post(path)
      raise_if_any_registered
      register_route(:POST, path)
    end

    def put(path)
      raise_if_any_registered
      register_route(:PUT, path)
    end

    def delete(path)
      raise_if_any_registered
      register_route(:DELETE, path)
    end

    def patch(path)
      raise_if_any_registered
      register_route(:PATCH, path)
    end

    def head(path)
      raise_if_any_registered
      register_route(:HEAD, path)
    end

    def options(path)
      raise_if_any_registered
      register_route(:OPTIONS, path)
    end

    def list
      @routes
    end

    def length
      @routes.length
    end

    private

    def raise_if_any_registered
      raise RuntimeError, "Cannot register routes after ANY handler" if has_any?
    end

    def register_route(method, path)
      route = Route.new(method: method.to_s.upcase, path: path, middlewares: @middlewares.dup)
      @routes << route
      route
    end

    def find(path)
      @routes.find { |r| r.path == path }
    end
  end
end
