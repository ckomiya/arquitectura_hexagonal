# Uso de búsqueda de dependencias en lugar de un receptor configurable para configurar el actor conducido.

# Este es un "Adapter" que implementa un puerto de salida (driven port).
class RateRepositoryBroker
  def initialize
    @tax_rate_repository_FR = TaxRateRepositoryFR.new
    @tax_rate_repository_US = TaxRateRepositoryUS.new
  end

  # Este método actúa como puerto de salida (driven port).
  # Devuelve la implementación correspondiente a un país dado.
  def repository_for(country)
    if country == "US"
      return @tax_rate_repository_US
    elsif country == "FR"
      return @tax_rate_repository_FR
    else
      return nil
    end
  end
end

# Esta clase es el "core domain" (núcleo de negocio) de nuestra arquitectura hexagonal.
# Implementa una lógica de negocio pura e independiente de la infraestructura.
# Consume puertos de salida mediante el broker.
class TaxCalculator
  def initialize(repository_broker)
    @my_rate_repository_broker = repository_broker
  end

  def tax_on(country, amount)
    tax_rate_repository = @my_rate_repository_broker.repository_for(country)
    amount * tax_rate_repository.tax_rate(amount)
  end
end

# Estos son adapters concretos de infraestructura que implementan el puerto "TaxRateRepository".
# Representan implementaciones externas que podrían ser reemplazadas sin afectar al dominio.

class TaxRateRepositoryFR
  def tax_rate(amount)
    0.30
  end
end

class TaxRateRepositoryUS
  def tax_rate(amount)
    0.15
  end
end

# Configuración de la aplicación (podría estar en el archivo principal de arranque).
# Aquí se ensamblan los componentes: inyectamos el broker al dominio.
my_tax_rate_broker = RateRepositoryBroker.new
my_calculator = TaxCalculator.new(my_tax_rate_broker)

# Pruebas del comportamiento del dominio
puts my_calculator.tax_on("FR", 2000)  # => 600.0
puts my_calculator.tax_on("US", 2000)  # => 300.0
