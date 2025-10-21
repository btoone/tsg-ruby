require "net/http"
require "json"
require "uri"

module Tsg
  module Messaging
    module Sms
      class Client
        def initialize(config = Tsg.configuration)
          @config = config
        end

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
            "Authorization" => "Bearer #{@config.api_key}"
          }
        end
      end
    end
  end
end
