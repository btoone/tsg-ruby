require "net/http"
require "json"
require "uri"

module Tsg
  module Messaging
    module Sms
      class Client
        def send_message(**message)
          Net::HTTP.post(uri, message.to_json, headers)
          Response.new
        end

        def uri
          URI.join(HOSTNAME, "/messages")
        end

        private

        def headers
          {
            "Content-Type" => "application/json",
            "Authorization" => "Bearer abc1234"
          }
        end
      end
    end
  end
end
