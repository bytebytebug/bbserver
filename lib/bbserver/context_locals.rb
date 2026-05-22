# frozen_string_literal: true

module BBServer
  class ContextLocals
    def initialize
      @storage: Hash[Symbol, untyped] = {}
    end

    def method_missing(name, *args, &block)
      if name.to_s.end_with?('=')
        key = name.to_s.chomp('=').to_sym
        @storage[key] = args.first
      elsif @storage.key?(name)
        @storage[name]
      else
        super
      end
    end

    def respond_to_missing?(name, include_private = false)
      @storage.key?(name.to_s.chomp('=').to_sym) || super
    end
  end
end
