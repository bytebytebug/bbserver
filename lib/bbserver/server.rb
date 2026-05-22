
# frozen_string_literal: true

module BBServer
  class Server
    def initialize(context)
      @context = context
    end

    def call(env)
      request = Request.new(env)
      response = Response.new
      
      router = Router.new(@context.routes)
      stack, params = router.match(request)
      http_context = HttpContext.new(@context, request, response, params)
      stack.execute(http_context)

      response.to_rack
    end
  end
end
