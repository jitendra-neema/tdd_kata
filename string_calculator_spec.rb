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

  context "when input contains negative numbers" do
    it "raises an error for a single negative number with default delimiters" do
      expect { string_calculator("-5,2") }.to raise_error("negatives not allowed: -5")
    end

    it "raises an error for a single negative number with new line delimiter" do
      expect { string_calculator("1\n-2") }.to raise_error("negatives not allowed: -2")
    end

    it "raises an error for multiple negative numbers with default delimiters" do
      expect { string_calculator("1,-2,-3,4") }.to raise_error("negatives not allowed: -2, -3")
    end

    it "raises an error for multiple negative numbers with custom delimiter" do
      expect { string_calculator("//|\n-1|2|-3|4") }.to raise_error("negatives not allowed: -1, -3")
    end

    it "raises an error for negative numbers mixed with spaces and new lines" do
      expect { string_calculator("//$\n 1 $ -2 \n -3 $ 4 ") }.to raise_error("negatives not allowed: -2, -3")
    end

    it "raises an error for all negatives, even if surrounded by whitespace" do
      expect { string_calculator("  -1 , 2 , -3 ") }.to raise_error("negatives not allowed: -1, -3")
    end

    it "does not raise an error when there are no negative numbers" do
      expect { string_calculator("1,2,3") }.not_to raise_error
    end

    it "does not raise an error for an empty string" do
      expect { string_calculator("") }.not_to raise_error
    end
  end

  describe "private methods" do
    describe ".extract_delimiters_and_numbers" do
      it "extracts a single-character delimiter and numbers string" do
        delimiters, numbers_str = StringCalculator.send(:extract_delimiters_and_numbers, "//;\n1;2;3")
        expect(delimiters).to include(Regexp.escape(";"), ",", "\n")
        expect(numbers_str).to eq("1;2;3")
      end

      it "extracts a custom delimiter with spaces" do
        delimiters, numbers_str = StringCalculator.send(:extract_delimiters_and_numbers, "//|\n 1 | 2 | 3 ")
        expect(delimiters).to include(Regexp.escape("|"), ",", "\n")
        expect(numbers_str).to eq(" 1 | 2 | 3 ")
      end

      it "extracts delimiter and handles empty numbers string" do
        delimiters, numbers_str = StringCalculator.send(:extract_delimiters_and_numbers, "//$\n")
        expect(delimiters).to include(Regexp.escape("$"), ",", "\n")
        expect(numbers_str).to eq("")
      end

      it "extracts delimiter and numbers string with new lines" do
        delimiters, numbers_str = StringCalculator.send(:extract_delimiters_and_numbers, "//:\n1:2\n3")
        expect(delimiters).to include(Regexp.escape(":"), ",", "\n")
        expect(numbers_str).to eq("1:2\n3")
      end
    end

    describe ".handle_negative_numbers" do
      it "raises error for one negative number" do
        expect { StringCalculator.send(:handle_negative_numbers, [1, -2, 3]) }
          .to raise_error("negatives not allowed: -2")
      end

      it "raises error for multiple negative numbers" do
        expect { StringCalculator.send(:handle_negative_numbers, [-1, -2, 3]) }
          .to raise_error("negatives not allowed: -1, -2")
      end

      it "does not raise error for no negative numbers" do
        expect { StringCalculator.send(:handle_negative_numbers, [1, 2, 3]) }
          .not_to raise_error
      end

      it "does not raise error for empty array" do
        expect { StringCalculator.send(:handle_negative_numbers, []) }
          .not_to raise_error
      end
    end
  end

  describe ".add edge cases" do
    it "returns 0 for input with only delimiters and whitespace" do
      expect(string_calculator(" , \n , ")).to eq(0)
    end

    it "returns 0 for custom delimiter input with only delimiters and whitespace" do
      expect(string_calculator("//;\n ; ; ")).to eq(0)
    end

    it "handles input with multiple consecutive delimiters" do
      expect(string_calculator("1,,2\n\n3")).to eq(6)
    end

    it "handles input with custom delimiter and consecutive delimiters" do
      expect(string_calculator("//|\n1||2|3")).to eq(6)
    end

    it "handles input with only whitespace" do
      expect(string_calculator("   ")).to eq(0)
    end

    it "handles input with numbers surrounded by multiple spaces" do
      expect(string_calculator("  1  ,   2   ,  3  ")).to eq(6)
    end

    it "handles input with custom delimiter and numbers surrounded by spaces" do
      expect(string_calculator("//$\n  1  $   2   $  3  ")).to eq(6)
    end
  end
end
