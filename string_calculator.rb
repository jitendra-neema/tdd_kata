class StringCalculator
  def self.add(string)
    if string.start_with?("//")
      delimiters, numbers_str = extract_delimiters_and_numbers(string)
      numbers = numbers_str.to_s.split(/#{delimiters.join('|')}/).map(&:strip).reject(&:empty?).map(&:to_i)
    else
      numbers = string.split(/,|\n/).map(&:strip).reject(&:empty?).map(&:to_i)
    end

    handle_negative_numbers(numbers)
    numbers.reduce(0, :+)
  end

  private

  def self.extract_delimiters_and_numbers(string)
    delimiter, numbers_str = string[2..].split("\n", 2)
    delimiters = [Regexp.escape(delimiter), ",", "\n"]
    [delimiters, numbers_str]
  end

  def self.handle_negative_numbers(numbers)
    negatives = numbers.select { |n| n < 0 }
    raise "negatives not allowed: #{negatives.join(', ')}" if negatives.any?
  end
end