require "test_helper"

class Tsg::Messaging::Sms::TestMessaging < Minitest::Test
  include Support::FixtureHelpers

  def setup
    stub_sms_request

    @client = client_class.new
  end

  def test_sends_a_message
    response = @client.send_message(expected_body)

    assert_requested :post, expected_uri, body: expected_body.to_json, times: 1
    assert_kind_of Tsg::Messaging::Sms::Response, response
  end

  private

  def stub_sms_request
    stub_request(:post, expected_uri)
      .with(body: expected_body.to_json)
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
      to: "18019990002",
      body: "Test message"
    }
  end

  def expected_response
    load_fixture("sms_success_response")
  end
end
