# frozen_string_literal: true

module BBServer
  class ExecutionStack
    def initialize(handler_class, middlewares)
      @handler_class = handler_class
      @middlewares = middlewares
    end

    def execute(context)
      chain = @middlewares.dup
      executor = Executor.new(chain, @handler_class, context)
      executor.call
    end

    class Executor
      def initialize(chain, handler_class, context)
        @chain = chain
        @handler_class = handler_class
        @context = context
      end

      def call
        if @chain.empty?
          handler = @handler_class.new(@context)
          handler.handle
        else
          middleware_class = @chain.shift.call
          middleware = middleware_class.new(@context, self)
          middleware.call
        end
      end
    end
  end
end
