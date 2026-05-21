
module BBServer

  class Server
    def call(env)
      [
        200,
        { "content-type" => "text/plain" },
        ["Hello BBServer"]
      ]
    end
  end

end
