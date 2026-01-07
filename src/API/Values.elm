module API.Values exposing (..)

-- Types


type Failure
    = Http Int
    | Data
    | Json String



-- Getters


toString : Failure -> String
toString error =
    case error of
        Http _ ->
            "Http Error"

        Json details ->
            details

        Data ->
            "Data Error"
