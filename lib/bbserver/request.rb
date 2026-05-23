# frozen_string_literal: true

module BBServer
  class Request
    attr_reader :env

    def initialize(env)
      @env = env
    end

    def body
      @body ||= env["rack.input"].read
    end

    def ip
      env["REMOTE_ADDR"]
    end
  end
end
