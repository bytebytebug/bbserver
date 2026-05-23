# frozen_string_literal: true

module BBServer
  class Middleware
    def initialize(context, next_executor)
      @context = context
      @next = next_executor
    end

    def call()
      @next.call
    end
  end
end
