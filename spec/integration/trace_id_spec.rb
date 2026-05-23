# frozen_string_literal: true

require 'integration_helper'

RSpec.describe 'Trace ID Integration' do
  class TraceIdMiddleware < BBServer::Middleware
    def call()
      ip = @context.request.ip
      trace_id = "#{Time.now.to_i}-#{ip}-#{rand(1000)}"
      @context.locals.set(:trace_id, trace_id)
      @next.call
    end
  end

  class TraceIdHandler < BBServer::Handler
    def handle
      trace_id = @context.locals.get(:trace_id)
      @context.response.write_body("Trace ID: #{trace_id}")
    end
  end

  let(:server) do
    context = BBServer::ServerContext.new
    routes = BBServer::RouteRegistry.new
    
    # Middleware expected as a proc that calls TraceIdMiddleware
    routes.use { TraceIdMiddleware }
    routes.any.call { TraceIdHandler }
    
    context.set_routes routes
    BBServer::Server.new(context)
  end

  def app
    server
  end

  it 'generates and retrieves a unique trace_id via locals' do
    get "/"
    expect(last_response.status).to eq(200)
    expect(last_response.body).to match(/Trace ID: \d+-127\.0\.0\.1-\d+/)
  end
end
