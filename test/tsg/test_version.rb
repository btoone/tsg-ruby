# frozen_string_literal: true

require "test_helper"

class Tsg::TestVersion < Minitest::Test
  def test_that_it_has_a_version_number
    refute_nil ::Tsg::VERSION
  end
end
