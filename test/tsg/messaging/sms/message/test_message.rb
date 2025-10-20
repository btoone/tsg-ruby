require_relative "../../../../test_helper"

class Tsg::Messaging::Sms::Message::TestMessage < Minitest::Test
  def setup
    @message = message_class.new(**message_params)
  end

  def test_to_hash_returns_a_hash
    result = @message.to_hash
    assert_kind_of Hash, result
    assert_equal message_params, result
  end

  def test_can_be_splatted_as_keywords
    keyword_receiver = ->(**kwargs) { kwargs }
    result = keyword_receiver.call(**@message)

    assert_equal message_params, result
  end

  def test_inspect_output_is_readable_format
    expected_output = "#<Tsg::Messaging::Sms::Message {from: \"18019990001\", to: [\"18019990002\"], body: \"Test message\"}>\n"

    assert_output(expected_output) { puts @message.inspect }
  end

  def test_access_existing_attributes_as_a_hash
    assert_equal "Test message", @message[:body]
  end

  private

  def message_class
    Tsg::Messaging::Sms::Message
  end

  def message_params
    {
      from: "18019990001",
      to: ["18019990002"],
      body: "Test message"
    }
  end
end
