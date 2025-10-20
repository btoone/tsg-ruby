require "net/http"
require "json"
require "uri"

module Tsg
  module Messaging
    module Sms
      class Client
        def send_message(**message)
          Net::HTTP.post(uri, message.to_json)
          Response.new
        end

        def uri
          URI.join(HOSTNAME, "/messages")
        end
      end
    end
  end
end
