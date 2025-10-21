require_relative "../../../test_helper"

class Tsg::Messaging::Sms::TestMessaging < Minitest::Test
  include Support::FixtureHelpers

  def setup
    Tsg.configure do |config|
      config.api_key = "abc1234"
    end
    stub_sms_request

    @sms_client = client_class.new
  end

  def test_send_a_message
    message = Tsg::Messaging::Sms::Message.new(**expected_body)

    response = @sms_client.send_message(**message)

    assert_requested :post, expected_uri, body: expected_body.to_json, times: 1
    assert_kind_of Tsg::Messaging::Sms::Response, response
  end

  private

  def stub_sms_request
    stub_request(:post, expected_uri)
      .with(
        body: expected_body.to_json,
        headers: {
          content_type: "application/json",
          authorization: "Bearer #{Tsg.configuration.api_key}"
        }
      )
      .to_return(status: 200, body: expected_response.to_json, headers: {})
  end

  def client_class
    Tsg::Messaging::Sms::Client
  end

  def expected_uri
    URI.join(Tsg::Messaging::Sms::HOSTNAME, "/messages").to_s
  end

  def expected_body
    {
      from: "18019990001",
      to: ["18019990002"],
      body: "Test message"
    }
  end

  def expected_response
    load_fixture("sms_success_response")
  end
end
