# frozen_string_literal: true

module BBServer
  class Params
    def initialize(data = {})
      @data = data
    end

    def [](key)
      @data[key.to_sym]
    end

    def get(key)
      self[key]
    end
  end
end
