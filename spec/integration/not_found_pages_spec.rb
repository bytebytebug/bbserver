# frozen_string_literal: true

require "integration_helper"

RSpec.describe "Not Found Pages Integration" do
  let(:server) do
    context = BBServer::ServerContext.new
    routes = BBServer::RouteRegistry.new
    routes.any.call { BBServer::Handlers::NotFoundHandler }
    
    context.set_routes routes
    BBServer::Server.new context
  end

  def app
    server
  end

  it "returns 404 for unknown path" do
    get "/not-found"
    expect(last_response.status).to eq(404)
  end
end
