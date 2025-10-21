require_relative "../../../../test_helper"

class Tsg::Messaging::Sms::Client::TestConfiguration < Minitest::Test
  def setup
    stub_sms_request
  end

  def test_raise_configuartion_error_when_missing_configuration
    client = client_class.new(nil)

    error = assert_raises(error_class) do
      client.send_message(**{})
    end

    assert_match(/missing configuration/i, error.message)
  end

  def test_raise_configuartion_error_when_api_key_missing
    client = client_class.new(Tsg::Configuration.new)

    error = assert_raises(error_class) do
      client.send_message(**{})
    end

    assert_match(/missing api key/i, error.message)
  end

  private

  def stub_sms_request
    url = URI.join(Tsg::Messaging::Sms::HOSTNAME, "/messages").to_s
    stub_request(:post, url)
  end

  def client_class
    Tsg::Messaging::Sms::Client
  end

  def error_class
    Tsg::Messaging::Sms::Client::ConfigurationError
  end
end
