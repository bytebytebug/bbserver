# frozen_string_literal: true

module BBServer
  class Route
    attr_reader :middlewares, :handler_proc

    def self.any(middlewares = [])
      new(method: nil, path: nil, middlewares: middlewares, any: true)
    end

    def initialize(method: nil, path: nil, middlewares: [], any: false)
      raise ArgumentError, "Method and Path are required for non-ANY routes" unless any || (method && path)
      
      @method = method
      @path = path
      @middlewares = middlewares
      @any = any
    end

    def method
      m = @method
      raise RuntimeError, "Method is not defined for this route" if m.nil?
      m
    end

    def path
      p = @path
      raise RuntimeError, "Path is not defined for this route" if p.nil?
      p
    end

    def any?
      @any
    end

    def use(&block)
      @middlewares << block
      self
    end

    def call(&block)
      @handler_proc = block
    end
  end
end
