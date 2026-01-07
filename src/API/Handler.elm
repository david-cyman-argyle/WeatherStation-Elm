module API.Handler exposing (json)

import API.Values as Failure exposing (Failure)
import Http exposing (Response)
import Json.Decode as Decode exposing (Decoder)



-- Functions


json : Decoder a -> Response String -> Result Failure a
json decoder response =
    case response of
        Http.GoodStatus_ _ body ->
            case Decode.decodeString decoder body of
                Ok result ->
                    Ok result

                Err e ->
                    Err (Failure.Json <| Decode.errorToString e)

        Http.BadStatus_ metadata body ->
            Failure.Http metadata.statusCode
                |> Err

        Http.BadUrl_ _ ->
            Failure.Http -1
                |> Err

        Http.Timeout_ ->
            Failure.Http -1
                |> Err

        Http.NetworkError_ ->
            Failure.Http -1
                |> Err
