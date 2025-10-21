require_relative "../test_helper"

class Tsg::TestConfigure < Minitest::Test
  def setup
    Tsg.configure do |config|
      config.api_key = "abc1234"
    end
  end

  def test_set_api_key
    assert_equal "abc1234", Tsg.configuration.api_key
  end
end
