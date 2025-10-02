class StringCalculator
  def self.add(string)
    if string.start_with?("//")
      # Extract custom delimiter
      delimiters, numbers_str = extract_delimiters_and_numbers(string)
      # Split numbers_str using all delimiters, remove whitespace and empty strings, convert to integers
      numbers = numbers_str.to_s.split(/#{delimiters.join('|')}/).map(&:strip).reject(&:empty?).map(&:to_i)
    else
      # Split string using comma or newline, remove whitespace and empty strings, convert to integers
      numbers = string.split(/,|\n/).map(&:strip).reject(&:empty?).map(&:to_i)
    end
    numbers.reduce(0, :+)
  end

  private

  def self.extract_delimiters_and_numbers(string)
    delimiter, numbers_str = string[2..].split("\n", 2)
    # Build an array of delimiters: custom, comma, and newline
    delimiters = [Regexp.escape(delimiter), ",", "\n"]
    [delimiters, numbers_str]
  end
end