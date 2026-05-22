# frozen_string_literal: true

module BBServer
  class Handler
    attr_reader :context

    def initialize(context)
      @context = context
    end

    def handle
      raise NotImplementedError
    end
  end
end
