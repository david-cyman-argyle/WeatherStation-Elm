module Values.Temperature exposing (Temperature, init, toFloat)

-- Types


type Temperature
    = Temperature Float



-- Functions


init : Float -> Temperature
init value =
    Temperature value


toFloat : Temperature -> Float
toFloat (Temperature value) =
    value


toString : Temperature -> String
toString (Temperature value) =
    String.fromFloat value ++ " °F"
