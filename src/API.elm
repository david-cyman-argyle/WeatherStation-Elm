module API exposing (getLatest)

-- Imports

import API.Resolver as Resolver
import API.Values exposing (Failure)
import API.WeatherSnapshot
import Http
import Models.WeatherSnapshot as WeatherSnapshot exposing (WeatherSnapshot)
import Task exposing (Task)
import Url exposing (Url)
import Url.Builder as Builder



-- Functions


getLatest : Url -> Task Failure WeatherSnapshot
getLatest baseUrl =
    Http.task
        { method = "GET"
        , headers = []
        , url = Builder.crossOrigin ((Url.toString >> trimTrailingSlash) baseUrl) [ "latest" ] []
        , body = Http.emptyBody
        , resolver = Resolver.json API.WeatherSnapshot.decoder WeatherSnapshot.init
        , timeout = Nothing
        }



-- Helpers


trimTrailingSlash : String -> String
trimTrailingSlash s =
    if String.endsWith "/" s then
        String.dropRight 1 s

    else
        s
