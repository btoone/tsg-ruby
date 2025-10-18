# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path("../lib", __dir__)
require "tsg"

require "minitest/autorun"

require "minitest/reporters"
Minitest::Reporters.use!

require "webmock/minitest"
require "pry"

# Load all support files
Dir[File.expand_path("support/**/*.rb", __dir__)].sort.each { |f| require f }
