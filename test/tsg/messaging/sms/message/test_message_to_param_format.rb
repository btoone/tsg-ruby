require_relative "../../../../test_helper"

class Tsg::Messaging::Sms::Message::BaseTest < Minitest::Test
  def setup
    @message = message_class.new(from: "", to: @to, body: "")
  end

  private

  def message_class
    Tsg::Messaging::Sms::Message
  end
end

class Tsg::Messaging::Sms::Message::ToAttributeWhenToAsArray < Tsg::Messaging::Sms::Message::BaseTest
  def test_to_attribute_is_an_array
    @to = ["18019990002"]
    assert_kind_of Array, @message.to
  end
end

class Tsg::Messaging::Sms::Message::ToAttributeWhenToAsString < Tsg::Messaging::Sms::Message::BaseTest
  def test_to_attribute_is_an_array
    @to = "18019990002"
    assert_kind_of Array, @message.to
  end

  def test_to_h_returns_an_array
    @to = "18019990002"
    assert_kind_of Array, @message.to_h[:to]
  end
end
