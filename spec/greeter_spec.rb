# frozen_string_literal: true

require "tutorial/greeter"

RSpec.describe Tutorial::Greeter do
  it "greets the world by default" do
    expect(described_class.hello).to eq("Hello, World!")
  end

  it "greets a provided name" do
    expect(described_class.hello("Ada")).to eq("Hello, Ada!")
  end
end
