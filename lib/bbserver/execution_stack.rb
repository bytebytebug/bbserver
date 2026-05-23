# frozen_string_literal: true

module BBServer
  class ExecutionStack
    def initialize(handler_class, middlewares)
      @handler_class = handler_class
      @middlewares = middlewares
    end

    def execute(context)
      chain = @middlewares.dup
      
      executor = Class.new do
        def initialize(chain, handler_class, ctx)
          @chain = chain
          @handler_class = handler_class
          @ctx = ctx
        end

        def call
          if @chain.empty?
            handler = @handler_class.new(@ctx)
            handler.handle
          else
            middleware_class = @chain.shift.call
            middleware = middleware_class.new(@ctx, self)
            middleware.call
          end
        end
      end.new(chain, @handler_class, context)
      
      executor.call
    end
  end
end
