module Page exposing (Msg, Page, init, subscriptions, title, update, view)

-- Imports

import Html exposing (Html)
import Page.Home as Home
import Page.Projects as Projects
import Page.Team as Team
import Route exposing (Route(..))
import Url exposing (Url)



-- Types


type Page
    = Unknown
    | Home Home.Model
    | Team Team.Model
    | Projects Projects.Model


type Msg
    = HomeMsg Home.Msg
    | TeamMsg Team.Msg
    | ProjectsMsg Projects.Msg



-- Init


init : Url -> Route.Route -> ( Page, Cmd Msg )
init apiUrl route =
    case route of
        Route.Unknown ->
            ( Unknown, Cmd.none )

        Route.Home ->
            let
                ( model, cmd ) =
                    Home.init
            in
            ( Home model, Cmd.map HomeMsg cmd )

        Route.Team ->
            let
                ( model, cmd ) =
                    Team.init
            in
            ( Team model, Cmd.map TeamMsg cmd )

        Route.Projects ->
            let
                ( model, cmd ) =
                    Projects.init apiUrl
            in
            ( Projects model, Cmd.map ProjectsMsg cmd )



-- Update


update : Msg -> Page -> ( Page, Cmd Msg )
update msg page =
    case ( msg, page ) of
        ( HomeMsg subMsg, Home subModel ) ->
            let
                ( newSubModel, newSubCmd ) =
                    Home.update subMsg subModel
            in
            ( Home newSubModel, Cmd.map HomeMsg newSubCmd )

        ( TeamMsg subMsg, Team subModel ) ->
            let
                ( newSubModel, newSubCmd ) =
                    Team.update subMsg subModel
            in
            ( Team newSubModel, Cmd.map TeamMsg newSubCmd )

        ( ProjectsMsg subMsg, Projects subModel ) ->
            let
                ( newSubModel, newSubCmd ) =
                    Projects.update subMsg subModel
            in
            ( Projects newSubModel, Cmd.map ProjectsMsg newSubCmd )

        ( HomeMsg _, _ ) ->
            ( page, Cmd.none )

        ( TeamMsg _, _ ) ->
            ( page, Cmd.none )

        ( ProjectsMsg _, _ ) ->
            ( page, Cmd.none )



-- Subscriptions


subscriptions : Page -> Sub Msg
subscriptions page =
    case page of
        Unknown ->
            Sub.none

        Home _ ->
            Sub.none

        Team _ ->
            Sub.none

        Projects model ->
            Projects.subscriptions model
                |> Sub.map ProjectsMsg



-- View


view : Page -> Html Msg
view page =
    case page of
        Unknown ->
            Html.text "Unknown"

        Home model ->
            Home.view model
                |> Html.map HomeMsg

        Team model ->
            Team.view model
                |> Html.map TeamMsg

        Projects model ->
            Projects.view model
                |> Html.map ProjectsMsg



-- Title


title : Page -> String
title page =
    case page of
        Unknown ->
            "Unknown"

        Home _ ->
            "FlexPrint Converge"

        Team _ ->
            "Team"

        Projects _ ->
            "Projects"
