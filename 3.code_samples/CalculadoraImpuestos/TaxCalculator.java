
// Puerto conductor (driving port)
interface ForCalculatingTaxes {
    double taxOn(double amount);
}

// Puerto conducido (driven port)
// Requiere que cada repositorio implemente la función taxRate(amount).
interface ForGettingTaxRates {
    double taxRate(double amount);
}

// implementa el puerto conductor y utiliza el puerto conducido
class TaxCalculator implements ForCalculatingTaxes {
    private ForGettingTaxRates taxRateRepository;

    public TaxCalculator(ForGettingTaxRates taxRateRepository) {
        this.taxRateRepository = taxRateRepository;
    }

    public double taxOn(double amount) {
        return amount * taxRateRepository.taxRate(amount);
    }
}

// Implementa el puerto conducido
class FixedTaxRateRepository implements ForGettingTaxRates {
    public double taxRate(double amount) {
        return 0.15;
    }
}




// Actúa como el configurador y, en este caso pequeño, también como el actor conductor
class Main {
    public static void main(String[] args) {

        // actua como configurador
        ForGettingTaxRates taxRateRepository = new FixedTaxRateRepository();
        ForCalculatingTaxes myCalculator = new TaxCalculator(taxRateRepository);

        // usa el puerto conductor como lo haría cualquier usuario.
        System.out.println(myCalculator.taxOn(100));
    }
}
