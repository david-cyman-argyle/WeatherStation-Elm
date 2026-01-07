module Main exposing (Model, Msg, main)

-- Imports

import Browser
import Browser.Navigation as Nav
import Html
import Html.Attributes as Attributes
import Html.Events as Events
import Page
import Ports
import Route exposing (Route)
import Tailwind
import Tailwind.Icons as Icons
import Url exposing (Url)



-- Types


type alias Flags =
    { count : Maybe Int
    , apiUrl : String
    }


type alias Internal =
    { key : Nav.Key
    , url : Url.Url
    , search : String
    , page : Page.Page
    , count : Int
    , apiUrl : Url
    }


type Model
    = Invalid
    | Valid Internal


type Msg
    = LinkClicked Browser.UrlRequest
    | UrlChanged Url.Url
    | SearchChanged String
    | OnCountFetched (Maybe Int)
    | IncrementCount
    | DecrementCount
    | PageMsg Page.Msg



--- Main


main : Program Flags Model Msg
main =
    Browser.application
        { init = init
        , view = view
        , update = update
        , subscriptions = subscriptions
        , onUrlChange = UrlChanged
        , onUrlRequest = LinkClicked
        }


init : Flags -> Url -> Nav.Key -> ( Model, Cmd Msg )
init flags url key =
    case Url.fromString flags.apiUrl of
        Nothing ->
            ( Invalid, Cmd.none )

        Just apiUrl ->
            let
                ( model, cmd ) =
                    Route.init url |> Page.init (Debug.log "url" apiUrl)
            in
            ( Valid
                { key = key
                , url = url
                , search = ""
                , page = model
                , count = flags.count |> Maybe.withDefault 0
                , apiUrl = apiUrl
                }
            , Cmd.batch [ Cmd.map PageMsg cmd, Ports.fetchCount () ]
            )



--- Update


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case model of
        Invalid ->
            ( model, Cmd.none )

        Valid internal ->
            case msg of
                LinkClicked urlRequest ->
                    case urlRequest of
                        Browser.Internal url ->
                            ( Valid { internal | url = url }, Nav.pushUrl internal.key (Url.toString url) )

                        Browser.External href ->
                            ( model, Nav.load href )

                UrlChanged url ->
                    let
                        route =
                            Route.init url

                        ( newPage, pageCmd ) =
                            Page.init internal.apiUrl route
                    in
                    ( Valid { internal | page = newPage, url = url }
                    , Cmd.map PageMsg pageCmd
                    )

                SearchChanged newSearch ->
                    ( Valid { internal | search = newSearch }
                    , Cmd.none
                    )

                PageMsg pageMsg ->
                    let
                        ( updatedPage, pageCmd ) =
                            Page.update pageMsg internal.page
                    in
                    ( Valid { internal | page = updatedPage }
                    , Cmd.map PageMsg pageCmd
                    )

                OnCountFetched maybeCount ->
                    case maybeCount of
                        Just countValue ->
                            ( Valid { internal | count = countValue }, Cmd.none )

                        Nothing ->
                            ( model, Cmd.none )

                IncrementCount ->
                    let
                        count =
                            internal.count + 1
                    in
                    ( Valid { internal | count = count }, Ports.saveCount count )

                DecrementCount ->
                    let
                        count =
                            internal.count - 1
                    in
                    ( Valid { internal | count = count }, Ports.saveCount count )



-- Subscriptions


subscriptions : Model -> Sub Msg
subscriptions model =
    case model of
        Invalid ->
            Sub.none

        Valid internal ->
            Sub.batch
                [ Page.subscriptions internal.page
                    |> Sub.map PageMsg
                , Ports.onCountReceived OnCountFetched
                ]



-- Views


view : Model -> Browser.Document Msg
view model =
    case model of
        Invalid ->
            { title = "Invalid Configuration"
            , body = [ Html.h1 [] [ Html.text "Invalid API URL provided." ] ]
            }

        Valid internal ->
            let
                containerModel =
                    { items = List.filterMap buildMenuItem [ Route.Home, Route.Team, Route.Projects ]
                    , selectedItem = Route.init internal.url |> buildMenuItem
                    , search = internal.search
                    }
            in
            { title = Page.title internal.page
            , body =
                Tailwind.appContainer
                    containerModel
                    SearchChanged
                    (Html.div [ Attributes.class "flex flex-col w-full dark:text-white" ]
                        [ Html.p [] [ Html.text ("Searching for: " ++ internal.search) ]
                        , Html.div [ Attributes.class "flex w-full items-center" ]
                            [ Html.button [ Events.onClick IncrementCount, Attributes.class "px-4 rounded hover:border" ] [ Html.text "+" ]
                            , Html.p [ Attributes.class "mx-2" ] [ Html.text ("Count: " ++ String.fromInt internal.count) ]
                            , Html.button [ Events.onClick DecrementCount, Attributes.class "px-4 rounded hover:border" ] [ Html.text "-" ]
                            ]
                        , Page.view internal.page |> Html.map PageMsg
                        ]
                    )
            }



-- Helpers


buildMenuItem : Route -> Maybe (Tailwind.MenuItem Msg)
buildMenuItem route =
    case route of
        Route.Home ->
            Just { title = "Dashboard", href = Route.toUrl Route.Home, icon = Tailwind.Svg Icons.dashboard }

        Route.Team ->
            Just { title = "Team", href = Route.toUrl Route.Team, icon = Tailwind.Svg Icons.team }

        Route.Projects ->
            Just { title = "Projects", href = Route.toUrl Route.Projects, icon = Tailwind.Svg Icons.projects }

        Route.Unknown ->
            Nothing
