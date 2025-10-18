module Tsg
  module Messaging
    module Sms
      class Client
        def send_message(data)
          Net::HTTP.post(uri, data.to_json)
          Response.new
        end

        def uri
          URI.join(HOSTNAME, "/messages")
        end
      end
    end
  end
end
