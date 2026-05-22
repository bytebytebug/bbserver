# frozen_string_literal: true

module BBServer::Handlers
  class NotFoundHandler
    def initialize(context)
      @context = context
    end

    def handle
      @context.response.write_status 404
      @context.response.write_body "Not Found"
    end
  end
end
