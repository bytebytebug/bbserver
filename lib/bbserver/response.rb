# frozen_string_literal: true

module BBServer
  class Response
    def initialize
      @status = 200
      @headers = {}
      @body = []
    end

    def write_status(status)
      @status = status
    end

    def write_header(key, value)
      @headers[key] = value
    end

    def has_header?(key)
      @headers.key?(key)
    end

    def write_body(body)
      @body << body
    end

    def to_rack
      [@status, @headers, @body]
    end
  end
end
