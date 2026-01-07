module API.WeatherSnapshot exposing (WeatherSnapshot, decoder)

-- Imports

import API.Conditions as Conditions exposing (Conditions)
import Json.Decode as Decode exposing (Decoder)
import Json.Decode.Pipeline as Decode



-- Types


type alias WeatherSnapshot =
    { conditions : Conditions }



-- Functions


decoder : Decoder WeatherSnapshot
decoder =
    Decode.succeed WeatherSnapshot
        |> Decode.required "conditions" Conditions.decoder
