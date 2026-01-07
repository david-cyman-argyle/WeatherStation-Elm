module API.Conditions exposing (Conditions, decoder)

-- Imports

import Json.Decode as Decode exposing (Decoder)
import Json.Decode.Pipeline as Decode



-- Types


type alias Conditions =
    { temperature : Float }



-- Functions


decoder : Decoder Conditions
decoder =
    Decode.succeed Conditions
        |> Decode.required "temperature" Decode.float
