class TaxCalculator
  def initialize(tax_rate_repository)
    @tax_rate_repository = tax_rate_repository
  end

  def tax_rate(amount)
    @tax_rate_repository.tax_rate(amount)
  end

  def tax_on(amount)
    amount * @tax_rate_repository.tax_rate(amount)
  end
end

class FixedTaxRateRepository
  def tax_rate(amount)
    0.15
  end
end

tax_rate_repository = FixedTaxRateRepository.new
my_calculator = TaxCalculator.new(tax_rate_repository)

#puts my_calculator.tax_rate(100)
puts my_calculator.tax_on(100)
