# frozen_string_literal: true

require "integration_helper"
require "json"

RSpec.describe "Complete Integration" do
  let(:server) do
    context = BBServer::ServerContext.new 
    routes = BBServer::RouteRegistry.new
    
    # Middleware: Auth simulation
    class AuthMiddleware < BBServer::Middleware
      def call
        if @context.request.env["HTTP_AUTHORIZATION"] == "123456token"
          @next.call
        else
          @context.response.write_status 401
          @context.response.write_body "Unauthorized"
        end
      end
    end
    routes.use { AuthMiddleware }

    # CRUD Handlers
    create_handler = Class.new do
      def initialize(ctx); @ctx = ctx; end
      def handle
        body = JSON.parse(@ctx.request.body)
        @ctx.response.write_status 201
        @ctx.response.write_body "Created: #{body['name']}"
      end
    end

    read_handler   = Class.new { def initialize(ctx); @ctx = ctx; end; def handle; @ctx.response.write_body "Item: #{@ctx.params[:id]}"; end }
    
    update_handler = Class.new do
      def initialize(ctx); @ctx = ctx; end
      def handle
        body = JSON.parse(@ctx.request.body)
        @ctx.response.write_body "Updated: #{body['name']}"
      end
    end

    delete_handler = Class.new { def initialize(ctx); @ctx = ctx; end; def handle; @ctx.response.write_status 204; end }

    routes.post("/items").call { create_handler }
    routes.get("/items/:id").call { read_handler }
    routes.put("/items/:id").call { update_handler }
    routes.delete("/items/:id").call { delete_handler }
    
    routes.any.call { BBServer::Handlers::NotFoundHandler }

    context.set_routes routes
    BBServer::Server.new context
  end

  def app
    server
  end

  it "successfully executes CRUD operations with valid token" do
    headers = { "HTTP_AUTHORIZATION" => "123456token", "CONTENT_TYPE" => "application/json" }
    
    post "/items", { name: "New Item" }.to_json, headers
    expect(last_response.status).to eq(201)
    expect(last_response.body).to eq("Created: New Item")

    get "/items/1", {}, headers
    expect(last_response.body).to eq("Item: 1")

    put "/items/1", { name: "Updated Item" }.to_json, headers
    expect(last_response.body).to eq("Updated: Updated Item")

    delete "/items/1", {}, headers
    expect(last_response.status).to eq(204)
  end

  it "returns 401 for requests without valid token" do
    get "/items/1"
    expect(last_response.status).to eq(401)
    expect(last_response.body).to eq("Unauthorized")
  end
end
