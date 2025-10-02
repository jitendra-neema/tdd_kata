require 'rspec'

require File.join(File.dirname(__FILE__), 'string_calculator')

describe StringCalculator do
  def string_calculator(input)
    StringCalculator.add(input)
  end

  describe ".add" do
    context "with comma separated numbers" do
      it "returns 0 for an empty string" do
        expect(string_calculator("")).to eq(0)
      end

      it "returns the number for a single number string" do
        expect(string_calculator("5")).to eq(5)
      end

      it "returns the sum for two numbers" do
        expect(string_calculator("3,4")).to eq(7)
      end

      it "returns the sum for multiple numbers" do
        expect(string_calculator("1,2,3,4,5")).to eq(15)
      end

      it "handles spaces around numbers" do
        expect(string_calculator(" 1 , 2 , 3 ")).to eq(6)
      end

      it "handles an unknown amount of numbers" do
        [1, 2, 5, 14, 41, 70, 100, 250].each do |count|
          numbers = (1..count).to_a
          input = numbers.join(',')
          expect(string_calculator(input)).to eq(numbers.sum)
        end
      end
    end

    context "with new line" do
      it "returns the sum for numbers with new lines between them" do
        expect(string_calculator("1\n2")).to eq(3)
      end

      it "returns the sum of multiple numbers with new lines and spaces between them" do
        expect(string_calculator("1\n2, 3")).to eq(6)
      end
    end

    context "with custom delimiters" do
      it "supports a custom single-character delimiter" do
      expect(string_calculator("//;\n1;2")).to eq(3)
      end

      it "supports a custom delimiter with spaces around numbers" do
      expect(string_calculator("//|\n 1 | 2 | 3 ")).to eq(6)
      end

      it "supports a custom delimiter and also default delimiters" do
      expect(string_calculator("//:\n1:2,3")).to eq(6) # 1, 2, and 3 are summed
      end

      it "returns the sum for multiple numbers with custom delimiter" do
      expect(string_calculator("//#\n1#2#3#4")).to eq(10)
      end

      it "returns the sum for custom delimiter mixed with new lines" do
      expect(string_calculator("//;\n1;2\n3")).to eq(6)
      end

      it "returns the sum for custom delimiter mixed with spaces and new lines" do
      expect(string_calculator("//$\n 1 $ 2 \n 3 $ 4 ")).to eq(10)
      end

      it "returns the sum for an empty string with custom delimiter" do
      expect(string_calculator("//;\n")).to eq(0)
      end

      it "returns the number for a single number string with custom delimiter" do
      expect(string_calculator("//;\n5")).to eq(5)
      end

      it "still supports default delimiters when no custom delimiter is provided" do
      expect(string_calculator("1,2\n3")).to eq(6)
      end
    end
  end
end