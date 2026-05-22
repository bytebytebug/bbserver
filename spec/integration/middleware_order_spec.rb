# frozen_string_literal: true

require "integration_helper"

RSpec.describe "Middleware Order Integration" do
  let(:server) do
    context = BBServer::ServerContext.new
    routes = BBServer::RouteRegistry.new
    
    # Middleware 2: Depende do m1
    routes.use do |ctx, next_step| 
      next_step.call(ctx)
      if ctx.response.has_header?("X-Middleware-1")
      ctx.response.write_header("X-Middleware-2", "true")
      end
    end

    # Middleware 1: Adiciona o header
    routes.use do |ctx, next_step|
      next_step.call(ctx)
      ctx.response.write_header("X-Middleware-1", "true")
    end
    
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
