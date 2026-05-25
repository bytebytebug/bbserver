# frozen_string_literal: true

module BBServer
  class ContextLocals
    def initialize
      @storage = {} #: Hash[Symbol, untyped]
    end

    def get(key)
      @storage[key.to_sym]
    end

    def set(key, value)
      @storage[key.to_sym] = value
    end

    def method_missing(name, *args, &block)
      if name.to_s.end_with?('=')
        set(name.to_s.chomp('='), args.first)
      elsif @storage.key?(name.to_sym)
        get(name)
      else
        super
      end
    end

    def respond_to_missing?(name, include_private = false)
      @storage.key?(name.to_s.chomp('=').to_sym) || super
    end
  end
end
