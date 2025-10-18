module Support
  module FixtureHelpers
    FIXTURE_DIR = File.expand_path("../fixtures", __dir__)

    def fixture_path(filename)
      File.join(FIXTURE_DIR, "#{filename}.json")
    end

    def load_fixture(filename)
      JSON.parse(File.read(fixture_path(filename)))
    end

    def load_raw_fixture(filename)
      File.read(fixture_path(filename))
    end
  end
end
