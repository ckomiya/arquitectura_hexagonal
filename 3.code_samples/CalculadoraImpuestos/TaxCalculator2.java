
// este patrón de inyección por setter es útil cuando se requiere más flexibilidad, pero debe usarse con cuidado para no dejar objetos mal configurados.

interface ForGettingTaxRates {
    double taxRate(double amount);
}

class TaxCalculator2 {
    private ForGettingTaxRates taxRateRepository;

    public void setTaxRateRepository(ForGettingTaxRates taxRateRepository) {
        this.taxRateRepository = taxRateRepository;
    }

    public double taxOn(double amount) {
        return amount * taxRateRepository.taxRate(amount);
    }
}

class FixedTaxRateRepository implements ForGettingTaxRates {
    public double taxRate(double amount) {
        return 0.15;
    }
}

class Main2 {
    public static void main(String[] args) {
        ForGettingTaxRates taxRateRepository = new FixedTaxRateRepository();
        TaxCalculator2 myCalculator = new TaxCalculator2();
        myCalculator.setTaxRateRepository(taxRateRepository);
        System.out.println(myCalculator.taxOn(2000));
    }
}
