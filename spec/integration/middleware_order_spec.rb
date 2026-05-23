# frozen_string_literal: true

require "integration_helper"

RSpec.describe "Middleware Order Integration" do
  class Middleware1 < BBServer::Middleware
    def call()
      
      @next.call

      @context.response.write_header("X-Middleware-1", "true")
    end
  end

  class Middleware2 < BBServer::Middleware
    def call()
      @next.call
      if @context.response.has_header?("X-Middleware-1")
        @context.response.write_header("X-Middleware-2", "true")
      end
    end
  end

  let(:server) do
    context = BBServer::ServerContext.new
    routes = BBServer::RouteRegistry.new
    
    routes.use { Middleware2 }
    routes.use { Middleware1 }
    
    routes.any.call { BBServer::Handlers::NotFoundHandler }
    
    context.set_routes routes
    BBServer::Server.new context
  end

  def app
    server
  end

  it "executes middlewares and allows m2 to depend on m1's modification" do
    get "/any-path"
    expect(last_response.headers["X-Middleware-1"]).to eq("true")
    expect(last_response.headers["X-Middleware-2"]).to eq("true")
    expect(last_response.body).to include("Not Found")
  end
end
