module API.Resolver exposing (..)

import API.Handler as Handler
import API.Values exposing (Failure)
import Http exposing (Resolver)
import Json.Decode as Decode exposing (Decoder)



-- Functions


json : Decoder a -> (a -> b) -> Resolver Failure b
json decoder transform =
    Decode.map transform decoder
        |> Handler.json
        |> Http.stringResolver
