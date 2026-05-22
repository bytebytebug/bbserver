# frozen_string_literal: true

# ------------------------------------------------------------------------------
# NOTE: Integration tests for the BBServer::Server#call method should be placed 
#       in dedicated integration test files.
# ------------------------------------------------------------------------------

RSpec.describe BBServer::Server do

  let(:context) { BBServer::ServerContext.new }
  let(:server) { BBServer::Server.new(context) }

  describe "#initialize" do
    it "sets the context" do
      expect(server.instance_variable_get(:@context)).to eq(context)
    end
  end

  describe "context validation" do
    it "raises RouteConfigurationError when set_routes is called without an any handler" do
      routes = BBServer::RouteRegistry.new
      expect { context.set_routes(routes) }.to raise_error(BBServer::RouteConfigurationError, "Any handler is required")
    end
  end
end
