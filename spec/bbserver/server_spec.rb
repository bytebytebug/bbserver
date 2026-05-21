# frozen_string_literal: true

RSpec.describe BBServer::Server do
  let(:app) { BBServer::Server.new }

  describe "#call" do
    it "returns 200 OK" do
      get "/"
      expect(last_response.status).to eq(200)
    end

    it "returns the correct content-type" do
      get "/"
      expect(last_response.headers["content-type"]).to eq("text/plain")
    end

    it "returns 'Hello BBServer' body" do
      get "/"
      expect(last_response.body).to eq("Hello BBServer")
    end
  end
end
