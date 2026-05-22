# frozen_string_literal: true

require "integration_helper"

RSpec.describe "Method Dispatch Integration" do
  let(:server) do 
    context = BBServer::ServerContext.new
    routes = BBServer::RouteRegistry.new
    
    get_handler = Class.new do
      def initialize(ctx); @ctx = ctx; end
      def handle; @ctx.response.write_body "GET"; end
    end
    post_handler = Class.new do
      def initialize(ctx); @ctx = ctx; end
      def handle; @ctx.response.write_body "POST"; end
    end
    any_handler = Class.new do
      def initialize(ctx); @ctx = ctx; end
      def handle; @ctx.response.write_body "ANY"; end
    end

    routes.get("/resource").call { get_handler }
    routes.post("/resource").call { post_handler }
    routes.any.call { any_handler }

    context.set_routes routes
    BBServer::Server.new context
  end

  def app
    server
  end

  it "dispatches to GET" do
    get "/resource"
    expect(last_response.body).to eq("GET")
  end

  it "dispatches to POST" do
    post "/resource"
    expect(last_response.body).to eq("POST")
  end

  it "dispatches to ANY for DELETE" do
    delete "/resource"
    expect(last_response.body).to eq("ANY")
  end
end
