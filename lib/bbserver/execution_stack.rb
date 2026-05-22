# frozen_string_literal: true

module BBServer
  class ExecutionStack
    def initialize(handler_class, middlewares)
      @handler_class = handler_class
      @middlewares = middlewares
    end

    def execute(context)
      chain = @middlewares.dup
      
      process = proc do |ctx|
        if chain.empty?
          handler = @handler_class.new(ctx)
          handler.handle
        else
          middleware = chain.shift
          middleware.call(ctx, process)
        end
      end
      
      process.call(context)
    end
  end
end
