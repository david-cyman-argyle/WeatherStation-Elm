module Tailwind exposing (MenuItem, MenuItemIcon(..), appContainer)

-- Imports

import Html exposing (Html)
import Html.Attributes as Attributes
import Html.Events as Events
import SelectList exposing (SelectList)
import Svg exposing (Svg)
import Tailwind.Elements as Elements
import Tailwind.Icons as Icons



-- Types


type MenuItemIcon msg
    = Image String
    | Svg (Svg msg)


type alias MenuItem msg =
    { title : String
    , href : String
    , icon : MenuItemIcon msg
    }


type alias Model msg =
    { items : List (MenuItem msg)
    , selectedItem : Maybe (MenuItem msg)
    , search : String
    }



-- Functions


appContainer : Model msg -> (String -> msg) -> Html msg -> List (Html msg)
appContainer model searchChanged content =
    [ mobileDialog model
    , desktopSidebar model
    , topBar model.search searchChanged
    , Html.main_ [ Attributes.class "lg:pl-20" ]
        [ Html.div [ Attributes.class "px-4 py-10 sm:px-6 lg:px-8 lg:py-6" ]
            [ content ]
        ]
    ]



-- Private


mobileDialog : Model msg -> Html msg
mobileDialog model =
    Elements.dialog
        [ Attributes.class "h-full" ]
        [ Html.node "dialog"
            [ Attributes.id "sidebar"
            , Attributes.class "backdrop:bg-transparent lg:hidden"
            ]
            [ Elements.dialogBackdrop [ Attributes.class "fixed inset-0 bg-gray-900/80 transition-opacity duration-300 ease-linear data-closed:opacity-0" ] []
            , Html.div [ Attributes.class "fixed inset-0 flex focus:outline-none", Attributes.tabindex 0 ]
                [ Elements.dialogPanel
                    [ Attributes.class "group/dialog-panel relative mr-16 flex w-full max-w-xs flex-1 transform transition duration-300 ease-in-out data-closed:-translate-x-full" ]
                    [ Html.div [ Attributes.class "absolute top-0 left-full flex w-16 justify-center pt-5 duration-300 ease-in-out group-data-closed/dialog-panel:opacity-0" ]
                        [ Html.button [ Attributes.type_ "button", Attributes.attribute "command" "close", Attributes.attribute "commandfor" "sidebar", Attributes.class "-m-2.5 p-2.5" ]
                            [ Html.span [ Attributes.class "sr-only" ] [ Html.text "Close sidebar" ]
                            , Icons.close
                            ]
                        ]
                    , Html.div [ Attributes.class "flex grow flex-col gap-y-5 overflow-y-auto bg-gray-900 px-6 pb-2 ring-1 ring-white/10" ]
                        [ Html.div [ Attributes.class "flex h-16 shrink-0 items-center" ]
                            [ Html.img [ Attributes.src "https://tailwindcss.com/plus-assets/img/logos/mark.svg?color=indigo&shade=500", Attributes.alt "Flex Print Converge", Attributes.class "h-8 w-auto" ] []
                            ]
                        , Html.nav [ Attributes.class "flex flex-1 flex-col" ]
                            [ Html.ul [ Attributes.attribute "role" "list", Attributes.class "-mx-2 flex-1 space-y-1" ]
                                (buildMenuElements selectedMobileMenuItem mobileMenuItem model)
                            ]
                        ]
                    ]
                ]
            ]
        ]


desktopSidebar : Model msg -> Html msg
desktopSidebar model =
    Html.div [ Attributes.class "hidden lg:fixed lg:inset-y-0 lg:left-0 lg:z-50 lg:block lg:w-20 lg:overflow-y-auto lg:bg-gray-900 lg:pb-4 dark:before:pointer-events-none dark:before:absolute dark:before:inset-0 dark:before:border-r dark:before:border-white/10 dark:before:bg-black/10" ]
        [ Html.div [ Attributes.class "relative flex h-16 shrink-0 items-center justify-center" ]
            [ Html.img [ Attributes.src "https://tailwindcss.com/plus-assets/img/logos/mark.svg?color=indigo&shade=500", Attributes.alt "Flex Print Converge", Attributes.class "h-8 w-auto" ] []
            ]
        , Html.nav [ Attributes.class "relative mt-8" ]
            [ Html.ul [ Attributes.attribute "role" "list", Attributes.class "flex flex-col items-center space-y-1" ]
                (buildMenuElements selectedDesktopMenuItem desktopMenuItem model)
            ]
        ]


topBar : String -> (String -> msg) -> Html msg
topBar search searchChanged =
    Html.div [ Attributes.class "lg:pl-20" ]
        [ Html.div [ Attributes.class "sticky top-0 z-40 flex h-16 shrink-0 items-center gap-x-4 border-b border-gray-200 bg-white px-4 shadow-xs sm:gap-x-6 sm:px-6 lg:px-8 dark:border-white/10 dark:bg-gray-900 dark:shadow-none dark:before:pointer-events-none dark:before:absolute dark:before:inset-0 dark:before:bg-black/10" ]
            [ Html.button [ Attributes.type_ "button", Attributes.attribute "command" "show-modal", Attributes.attribute "commandfor" "sidebar", Attributes.class "-m-2.5 p-2.5 text-gray-700 lg:hidden dark:text-gray-400" ]
                [ Html.span [ Attributes.class "sr-only" ] [ Html.text "Open sidebar" ]
                , Icons.sidebar
                ]
            , Html.div [ Attributes.class "h-6 w-px bg-gray-900/10 lg:hidden" ] []
            , Html.div [ Attributes.class "flex flex-1 gap-x-4 self-stretch lg:gap-x-6" ]
                [ Html.form [ Attributes.action "#", Attributes.method "GET", Attributes.class "grid flex-1 grid-cols-1" ]
                    [ Html.input
                        [ Attributes.name "search"
                        , Attributes.placeholder "Search"
                        , Attributes.value search
                        , Events.onInput searchChanged
                        , Attributes.class "col-start-1 row-start-1 block size-full bg-white pl-8 text-base text-gray-900 outline-hidden placeholder:text-gray-400 sm:text-sm/6 dark:bg-gray-900 dark:text-white dark:placeholder:text-gray-500"
                        ]
                        []
                    , Icons.search
                    ]
                ]
            , Html.div [ Attributes.class "hidden lg:block lg:h-6 lg:w-px lg:bg-gray-900/10" ] []
            , Elements.dropdown
                [ Attributes.class "relative" ]
                [ Html.button [ Attributes.class "relative flex items-center" ]
                    [ Html.span [ Attributes.class "absolute -inset-1.5" ] []
                    , Html.span [ Attributes.class "sr-only" ] [ Html.text "Open user menu" ]
                    , Html.img [ Attributes.src "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-1.2.1&ixid=eyJhcHBfaWQiOjEyMDd9&auto=format&fit=facearea&facepad=2&w=256&h=256&q=80", Attributes.alt "", Attributes.class "size-8 rounded-full bg-gray-50 outline -outline-offset-1 outline-black/5" ] []
                    , Html.span [ Attributes.class "hidden lg:flex lg:items-center" ]
                        [ Html.span [ Attributes.class "ml-4 text-sm/6 font-semibold text-gray-900 dark:text-white" ]
                            [ Html.text "Tom Fall" ]
                        , Icons.down
                        ]
                    ]
                , Elements.menu
                    [ Attributes.attribute "anchor" "bottom end"
                    , Attributes.class "w-32 origin-top-right rounded-md bg-white py-2 shadow-lg outline outline-gray-900/5 transition transition-discrete [--anchor-gap:--spacing(2.5)] data-closed:scale-95 data-closed:transform data-closed:opacity-0 data-enter:duration-100 data-enter:ease-out data-leave:duration-75 data-leave:ease-in dark:bg-gray-800 dark:shadow-none dark:-outline-offset-1 dark:outline-white/10"
                    ]
                    [ Html.a [ Attributes.href "#", Attributes.class "block px-3 py-1 text-sm/6 text-gray-900 focus:bg-gray-50 focus:outline-hidden dark:text-white dark:focus:bg-white/5" ]
                        [ Html.text "Your Profile" ]
                    , Html.a [ Attributes.href "#", Attributes.class "block px-3 py-1 text-sm/6 text-gray-900 focus:bg-gray-50 focus:outline-hidden dark:text-white dark:focus:bg-white/5" ]
                        [ Html.text "Sign Out" ]
                    ]
                ]
            ]
        ]


buildMenuElements : (MenuItem msg -> Html msg) -> (MenuItem msg -> Html msg) -> Model msg -> List (Html msg)
buildMenuElements mapSelected mapNotSelected model =
    case model.selectedItem of
        Nothing ->
            List.map mapNotSelected model.items

        Just selected ->
            List.map
                (\item ->
                    if item == selected then
                        mapSelected item

                    else
                        mapNotSelected item
                )
                model.items


selectedMobileMenuItem : MenuItem msg -> Html msg
selectedMobileMenuItem item =
    Html.li []
        [ Html.a [ Attributes.href item.href, Attributes.class "group flex gap-x-3 rounded-md bg-gray-800 p-2 text-sm/6 font-semibold text-white" ]
            [ getIcon item.icon
            , Html.text item.title
            ]
        ]


mobileMenuItem : MenuItem msg -> Html msg
mobileMenuItem item =
    Html.li []
        [ Html.a [ Attributes.href item.href, Attributes.class "group flex gap-x-3 rounded-md p-3 text-sm/6 font-semibold text-gray-400 hover:bg-white/5 hover:text-white" ]
            [ getIcon item.icon
            , Html.text item.title
            ]
        ]


selectedDesktopMenuItem : MenuItem msg -> Html msg
selectedDesktopMenuItem item =
    Html.a [ Attributes.href item.href, Attributes.class "group flex gap-x-3 rounded-md bg-gray-800 p-2 text-sm/6 font-semibold text-white" ]
        [ getIcon item.icon
        , Html.span [ Attributes.class "sr-only" ] [ Html.text item.title ]
        ]


desktopMenuItem : MenuItem msg -> Html msg
desktopMenuItem item =
    Html.a [ Attributes.href item.href, Attributes.class "group flex gap-x-3 rounded-md p-2 text-sm/6 font-semibold text-gray-400 hover:bg-gray-800 hover:text-white" ]
        [ getIcon item.icon
        , Html.span [ Attributes.class "sr-only" ] [ Html.text item.title ]
        ]


getIcon : MenuItemIcon msg -> Html msg
getIcon icon =
    case icon of
        Image src ->
            Html.img [ Attributes.src src, Attributes.class "size-6 shrink-0" ] []

        Svg svgIcon ->
            svgIcon
