# Adaptador web primario para una aplicación escrita en el estilo de arquitectura Hexagonal
# usando Rack como capa de entrada/salida web (HTTP).

# Rack es una interfaz minimalista para conectar aplicaciones web escritas en Ruby con servidores web.

require 'rack'
require 'pathname'
require_relative '../src/html_from_template_file'


# Primary adapter to SmallerWebHexagon, using Rack for web-type I/O
class RackHttpAdapter

  def initialize(hex_app, views_folder)
    @app = hex_app
    @views_folder = views_folder  # ruta donde están las vistas HTML (.erb)
  end

  # Este método es el punto de entrada HTTP, requerido por Rack. Recibe un env, que representa la solicitud HTTP.
  def call(env) # hooks into the Rack Request chain

    # Extrae el valor del path
    request = Rack::Request.new(env)
    value =  path_as_number(request)
    # Por ejemplo, si el usuario entra a /200, se extrae el número 200.

    # Llama a la lógica de negocio
    rate, result = @app.rate_and_result  value

    # Arma el modelo de salida
    out = {
        out_action:   'result_view',
        value:  value,
        rate:   rate,
        result: result
    }

    # Carga y procesa la plantilla
    template_path = Pathname.new(@views_folder).join(out[:out_action]).sub_ext('.erb')
    page = html_from_template_file(template_path , binding)

    # Crea una respuesta HTTP con el HTML renderizado
    response = Rack::Response.new
    response.write(page)
    response.finish
  end

  private

  # ==== utilities for reading a Rack Request ====

  # Convierte el contenido de la ruta en número. Si no es número, devuelve 0
  def path_as_number(request)
    number_or_zero(path_contents(request))
  end

  # Devuelve el contenido del path sin el / inicial.
  def path_contents(request)
    request.path[ 1..request.path.size ]
  end

 # Convierte una string a número si puede, si no, devuelve 0
  def number_or_zero(s)
    i= s.to_i
    i.to_s == s ? i : 0
  end

end