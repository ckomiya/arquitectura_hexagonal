# run the Smaller Web Hexagon from a browser


#config.ru es como el main de tu app Rack.

# Usa run para decirle a Rack qué objeto ejecutar como aplicación.

# Te permite correr tu app sin necesidad de Sinatra, Rails ni nada más.

require './src/smaller_web_hexagon'
require './src/rack_http_adapter'
require './src/raters'

hex = SmallerWebHexagon.new(InCodeRater.new)
app = RackHttpAdapter.new(hex,"./src/views/")

run app