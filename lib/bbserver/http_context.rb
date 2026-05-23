# frozen_string_literal: true

module BBServer
  class HttpContext
    attr_reader :request, :response, :server_context, :params, :locals

    def initialize(server_context, request, response, params)
      @server_context = server_context
      @request = request
      @response = response
      @params = params
      @locals = ContextLocals.new
    end
  end
end
