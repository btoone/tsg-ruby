require "net/http"
require "json"
require "uri"

module Tsg
  module Messaging
    module Sms
      class Client
        class ConfigurationError < Error; end

        def initialize(config = Tsg.configuration)
          @config = config
        end

        def send_message(**message)
          validate_configuration!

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

        def validate_configuration!
          raise ConfigurationError, "Missing configuration" if @config.nil?

          unless @config.valid?
            raise ConfigurationError, "Missing API key"
          end
        end
      end
    end
  end
end
