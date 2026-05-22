# frozen_string_literal: true

RSpec.describe BBServer::RouteRegistry do
  describe "#any" do
    it "registers a catch-all route" do
      routes = BBServer::RouteRegistry.new
      routes.any.call { "fallback" }
      
      expect(routes.has_any?).to be true
      expect(routes.get_any.any?).to be true
      expect(routes.get_any.handler_proc.call).to eq("fallback")
    end

    it "ensures the any handler is the last one in the list and prevents further registration" do
      routes = BBServer::RouteRegistry.new
      routes.get("/first").call { "first" }
      routes.any { "fallback" }
      
      expect { routes.get("/second") }.to raise_error(RuntimeError, "Cannot register routes after ANY handler")
    end
  end

  describe "#length" do
    it "returns 0 when no routes are registered" do
      routes = BBServer::RouteRegistry.new
      expect(routes.length).to eq(0)
    end

    it "returns the number of registered routes" do
      routes = BBServer::RouteRegistry.new
      routes.get("/").call { "home" }
      routes.get("/about").call { "about" }
      
      expect(routes.length).to eq(2)
    end
  end

  it "returns the number of registered middlewares per route based on declaration order" do
    routes = BBServer::RouteRegistry.new
    routes.use { Class.new }
    routes.get("/").call { Class.new }
    routes.use { Class.new }
    routes.get("/hello").call { Class.new }

    expect(routes.list.find {|r| r.path == "/"}.middlewares.length).to eq(1)
    expect(routes.list.find {|r| r.path == "/hello"}.middlewares.length).to eq(2)
  end

  it "adds route-specific middleware" do
    routes = BBServer::RouteRegistry.new
    routes.use { Class.new }
    routes.get("/").use { Class.new }.call { Class.new }
    routes.get("/home").call { Class.new }

    expect(routes.list[0].middlewares.length).to eq(2)
    expect(routes.list[1].middlewares.length).to eq(1)
  end

  it "registers routes with all supported HTTP verbs" do
    routes = BBServer::RouteRegistry.new
    routes.get("/").call { "get" }
    routes.post("/").call { "post" }
    routes.put("/").call { "put" }
    routes.delete("/").call { "delete" }
    routes.patch("/").call { "patch" }
    routes.head("/").call { "head" }
    routes.options("/").call { "options" }

    methods = routes.list.map(&:method)
    expect(methods).to match_array(["GET", "POST", "PUT", "DELETE", "PATCH", "HEAD", "OPTIONS"])
  end
end
