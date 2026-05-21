# frozen_string_literal: true

RSpec.describe BBServer::RouteRegistry do
  describe "#length" do
    it "returns 0 when no routes are registered" do
      routes = BBServer::RouteRegistry.new
      expect(routes.length).to eq(0)
    end

    it "returns the number of registered routes" do
      routes = BBServer::RouteRegistry.new
      routes.get("/") { "home" }
      routes.get("/about") { "about" }
      
      expect(routes.length).to eq(2)
    end
  end

  describe "#list" do
    it "returns the collection of registered routes" do
      routes = BBServer::RouteRegistry.new
      handler = -> { "home" }
      routes.get("/", &handler)

      expect(routes.list).to contain_exactly(
        { method: "GET", path: "/", handler: handler }
      )
    end
  end
end
