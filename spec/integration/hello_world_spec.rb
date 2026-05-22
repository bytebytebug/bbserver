# frozen_string_literal: true

require "integration_helper"

RSpec.describe "Hello World Integration" do
  let(:hello_handler) do
    Class.new(BBServer::Handler) do
      def handle
        name = param("name") || "World"
        send_text(content: "Hello #{name}!")
      end

      def send_text(status: 200, content:)
        context.response.write_status status
        context.response.write_header "content-type", "text/plain"
        context.response.write_body content
      end

      def param(name)
        context.params.get(name) 
      end
    end
  end

  let(:server) do
    context = BBServer::ServerContext.new 
    routes = BBServer::RouteRegistry.new

    handler = hello_handler
    routes.get("/").call { handler }
    routes.get("/hello/:name").call { handler }
    routes.any.call { BBServer::Handlers::NotFoundHandler }

    context.set_routes routes
    BBServer::Server.new context
  end

  def app
    server
  end

  it "returns 'Hello World!' body" do
    get "/"
    expect(last_response.body).to eq("Hello World!")
  end

  it "returns 'Hello BBServer!' body" do
    get "/hello/BBServer"
    expect(last_response.body).to eq("Hello BBServer!")
  end
end
