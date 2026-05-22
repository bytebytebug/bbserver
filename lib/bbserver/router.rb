# frozen_string_literal: true


module BBServer
  class Router
    def initialize(routes)
      @routes = routes
    end

    def match(request)
      path = request.instance_variable_get(:@env)["PATH_INFO"] || "/"
      method = request.instance_variable_get(:@env)["REQUEST_METHOD"] || "GET"
      
      route, params = find_route(path, method)
      
      raise RouteNotFoundError, "No route found for #{method} #{path}" unless route
      
      handler_class = route.handler_proc.call
      stack = ExecutionStack.new(handler_class, route.middlewares)
      
      [stack, Params.new(params || {})]
    end

    private

    def find_route(path, method)
      @routes.list.each do |route|
        return [route, {}] if route.any?
        
        next unless route.method == method
        
        parts = route.path.split('/')
        path_parts = path.split('/')
        
        next unless parts.size == path_parts.size
        
        params = {}
        match = parts.each_with_index.all? do |part, i|
          if part.start_with?(':')
            params[part[1..-1].to_sym] = path_parts[i]
            true
          else
            part == path_parts[i]
          end
        end
        
        return [route, params] if match
      end
      nil
    end
  end
end
