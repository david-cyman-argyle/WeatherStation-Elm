module Page.Home exposing (Model, Msg, init, update, view)

-- Imports

import Html exposing (Html)



-- Types


type Model
    = Model Internal


type alias Internal =
    {}


type Msg
    = NoMsg



-- Init


init : ( Model, Cmd Msg )
init =
    ( Model {}, Cmd.none )



-- Update


update : Msg -> Model -> ( Model, Cmd Msg )
update _ model =
    ( model, Cmd.none )



-- Views


view : Model -> Html Msg
view _ =
    Html.text "Welcome to the Home Page!"
