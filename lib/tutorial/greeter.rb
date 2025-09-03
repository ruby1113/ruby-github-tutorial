# frozen_string_literal: true

module Tutorial
  # Greeter says hello to a given name
  class Greeter
    DEFAULT_NAME = "World"

    def self.hello(name = nil)
      who = (name && !name.strip.empty?) ? name.strip : DEFAULT_NAME
      "Hello, #{who}!"
    end
  end
end
