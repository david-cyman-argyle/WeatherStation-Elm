module Route exposing (Route(..), init, isEqual, toUrl)

-- Imports

import Url exposing (Url)
import Url.Builder as Builder
import Url.Parser as Parser exposing ((</>), (<?>), Parser)



-- Types


type Route
    = Unknown
    | Home
    | Team
    | Projects



-- Parser


routeParser : Parser (Route -> a) a
routeParser =
    Parser.oneOf
        [ Parser.map Home Parser.top
        , Parser.map Team (Parser.s "team")
        , Parser.map Projects (Parser.s "projects")
        ]



-- URL


init : Url -> Route
init url =
    case
        Parser.parse routeParser
            url
    of
        Just route ->
            route

        Nothing ->
            Unknown


toUrl : Route -> String
toUrl route =
    let
        ( components, query ) =
            case route of
                Unknown ->
                    ( [ "" ], [] )

                Home ->
                    ( [ "" ], [] )

                Team ->
                    ( [ "team" ], [] )

                Projects ->
                    ( [ "projects" ], [] )
    in
    Builder.absolute components query



-- Helpers


isEqual : Route -> Route -> Bool
isEqual a b =
    case ( a, b ) of
        ( Unknown, Unknown ) ->
            True

        ( Home, Home ) ->
            True

        ( Team, Team ) ->
            True

        ( Projects, Projects ) ->
            True

        ( Unknown, _ ) ->
            False

        ( Home, _ ) ->
            False

        ( Team, _ ) ->
            False

        ( Projects, _ ) ->
            False
