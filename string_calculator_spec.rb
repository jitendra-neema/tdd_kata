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
  end
end