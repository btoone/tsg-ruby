require "forwardable"

module Tsg
  module Messaging
    module Sms
      class Message
        extend Forwardable

        attr_reader :from, :to, :body

        def_delegators :to_h, :[]

        def initialize(from:, to:, body:)
          @from = from
          @to = Array(to)
          @body = body
        end

        def to_h
          {
            from: @from,
            to: @to,
            body: @body
          }
        end

        def to_hash
          to_h
        end

        def inspect
          "#<#{self.class} #{to_h.inspect}>"
        end
      end
    end
  end
end
