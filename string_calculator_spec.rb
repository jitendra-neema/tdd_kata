require 'rspec'

require File.join(File.dirname(__FILE__), 'string_calculator')

describe StringCalculator do
  def string_calculator(input)
    StringCalculator.add(input)
  end

  describe ".add" do
    it "returns 0 for an empty string" do
      expect(string_calculator("")).to eq(0)
    end

    it "returns the number for a single number string" do
      expect(string_calculator("5")).to eq(5)
    end

    it "returns the sum for two numbers" do
      expect(string_calculator("3,4")).to eq(7)
    end
  end
end