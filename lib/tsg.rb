# frozen_string_literal: true

require_relative "tsg/version"
require_relative "tsg/messaging/sms"
require_relative "tsg/messaging/sms/client"
require_relative "tsg/messaging/sms/message"
require_relative "tsg/messaging/sms/response"

module Tsg
  class Error < StandardError; end

  class << self
    attr_accessor :configuration
  end

  def self.configure
    self.configuration ||= Configuration.new
    yield(configuration)
  end

  class Configuration
    attr_accessor :api_key
  end
end
