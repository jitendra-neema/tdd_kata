class StringCalculator
  def self.add(string)
    numbers = string.split(/,|\n/).map(&:strip).map(&:to_i)
    numbers.reduce(0, :+)
  end
end