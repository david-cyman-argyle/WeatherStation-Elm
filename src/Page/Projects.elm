module Page.Projects exposing (Model, Msg, init, subscriptions, update, view)

-- Imports

import API
import API.Values as Failure exposing (Failure)
import API.WeatherSnapshot
import Html exposing (Html)
import Json.Decode as Decode
import Models.WeatherSnapshot as WeatherSnapshot exposing (WeatherSnapshot)
import Ports
import RemoteData exposing (RemoteData)
import Task
import Url exposing (Url)
import Values.Temperature as Temperature



-- Types


type Model
    = Model Internal


type alias Internal =
    { apiUrl : Url
    , snapshot : RemoteData Failure WeatherSnapshot
    }


type Msg
    = WebSocketReceivedText String
    | ReceivedSnapshot (Result Failure WeatherSnapshot)



-- Init


init : Url -> ( Model, Cmd Msg )
init apiUrl =
    ( Model { apiUrl = apiUrl, snapshot = RemoteData.Loading }
    , Cmd.batch
        [ Ports.connectWebSocket ()
        , Task.attempt ReceivedSnapshot (API.getLatest apiUrl)
        ]
    )



-- Update


update : Msg -> Model -> ( Model, Cmd Msg )
update msg (Model model) =
    case msg of
        WebSocketReceivedText text ->
            let
                snapshot =
                    Decode.decodeString API.WeatherSnapshot.decoder text
                        |> RemoteData.fromResult
                        |> RemoteData.map WeatherSnapshot.init
                        |> RemoteData.mapError (\_ -> Failure.Data)
            in
            ( Model { model | snapshot = snapshot }, Cmd.none )

        ReceivedSnapshot (Ok snapshot) ->
            ( Model { model | snapshot = RemoteData.Success snapshot }, Cmd.none )

        ReceivedSnapshot (Err error) ->
            ( Model { model | snapshot = RemoteData.Failure error }, Cmd.none )



-- Ports
-- Subscriptions


subscriptions : Model -> Sub Msg
subscriptions _ =
    Ports.onWebSocketText WebSocketReceivedText



-- Views


view : Model -> Html Msg
view (Model model) =
    case model.snapshot of
        RemoteData.NotAsked ->
            Html.text "No data requested."

        RemoteData.Loading ->
            Html.text "Loading..."

        RemoteData.Failure error ->
            Html.text ("Error: " ++ Failure.toString error)

        RemoteData.Success snapshot ->
            Html.text ("Temperature: " ++ String.fromFloat (Temperature.toFloat snapshot.conditions.temperature))
