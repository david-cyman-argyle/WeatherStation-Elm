module Tailwind.Icons exposing (close, dashboard, down, projects, search, sidebar, team)

import Html exposing (Html)
import Html.Attributes as Attributes
import Svg
import Svg.Attributes as SvgAttributes


dashboard : Html msg
dashboard =
    Svg.svg [ SvgAttributes.viewBox "0 0 24 24", SvgAttributes.fill "none", SvgAttributes.stroke "currentColor", SvgAttributes.strokeWidth "1.5", Attributes.attribute "data-slot" "icon", SvgAttributes.class "size-6 shrink-0" ]
        [ Svg.path
            [ SvgAttributes.d "m2.25 12 8.954-8.955c.44-.439 1.152-.439 1.591 0L21.75 12M4.5 9.75v10.125c0 .621.504 1.125 1.125 1.125H9.75v-4.875c0-.621.504-1.125 1.125-1.125h2.25c.621 0 1.125.504 1.125 1.125V21h4.125c.621 0 1.125-.504 1.125-1.125V9.75M8.25 21h8.25"
            , SvgAttributes.strokeLinecap "round"
            , SvgAttributes.strokeLinejoin "round"
            ]
            []
        ]


team : Html msg
team =
    Svg.svg [ SvgAttributes.viewBox "0 0 20 20", SvgAttributes.fill "currentColor", Attributes.attribute "data-slot" "icon", SvgAttributes.class "size-6 shrink-0" ]
        [ Svg.path
            [ SvgAttributes.d "M15 19.128a9.38 9.38 0 0 0 2.625.372 9.337 9.337 0 0 0 4.121-.952 4.125 4.125 0 0 0-7.533-2.493M15 19.128v-.003c0-1.113-.285-2.16-.786-3.07M15 19.128v.106A12.318 12.318 0 0 1 8.624 21c-2.331 0-4.512-.645-6.374-1.766l-.001-.109a6.375 6.375 0 0 1 11.964-3.07M12 6.375a3.375 3.375 0 1 1-6.75 0 3.375 3.375 0 0 1 6.75 0Zm8.25 2.25a2.625 2.625 0 1 1-5.25 0 2.625 2.625 0 0 1 5.25 0Z"
            , SvgAttributes.strokeLinecap "round"
            , SvgAttributes.strokeLinejoin "round"
            ]
            []
        ]


projects : Html msg
projects =
    Svg.svg [ SvgAttributes.viewBox "0 0 24 24", SvgAttributes.fill "none", SvgAttributes.stroke "currentColor", SvgAttributes.strokeWidth "1.5", Attributes.attribute "data-slot" "icon", SvgAttributes.class "size-6 shrink-0" ]
        [ Svg.path
            [ SvgAttributes.d "M2.25 12.75V12A2.25 2.25 0 0 1 4.5 9.75h15A2.25 2.25 0 0 1 21.75 12v.75m-8.69-6.44-2.12-2.12a1.5 1.5 0 0 0-1.061-.44H4.5A2.25 2.25 0 0 0 2.25 6v12a2.25 2.25 0 0 0 2.25 2.25h15A2.25 2.25 0 0 0 21.75 18V9a2.25 2.25 0 0 0-2.25-2.25h-5.379a1.5 1.5 0 0 1-1.06-.44Z"
            , SvgAttributes.strokeLinecap "round"
            , SvgAttributes.strokeLinejoin "round"
            ]
            []
        ]


close : Html msg
close =
    Svg.svg [ SvgAttributes.viewBox "0 0 20 20", SvgAttributes.fill "none", SvgAttributes.stroke "currentColor", SvgAttributes.strokeWidth "1.5", Attributes.attribute "data-slot" "icon", SvgAttributes.class "size-6 text-white" ]
        [ Svg.path
            [ SvgAttributes.d "M6 18 18 6M6 6l12 12", SvgAttributes.strokeLinecap "round", SvgAttributes.strokeLinejoin "round" ]
            []
        ]


sidebar : Html msg
sidebar =
    Svg.svg [ SvgAttributes.viewBox "0 0 24 24", SvgAttributes.fill "none", SvgAttributes.stroke "currentColor", SvgAttributes.strokeWidth "1.5", Attributes.attribute "data-slot" "icon", SvgAttributes.class "size-6" ]
        [ Svg.path [ SvgAttributes.d "M3.75 6.75h16.5M3.75 12h16.5m-16.5 5.25h16.5", SvgAttributes.strokeLinecap "round", SvgAttributes.strokeLinejoin "round" ] []
        ]


search : Html msg
search =
    Svg.svg [ SvgAttributes.viewBox "0 0 20 20", SvgAttributes.fill "currentColor", Attributes.attribute "data-slot" "icon", SvgAttributes.class "pointer-events-none col-start-1 row-start-1 size-5 self-center text-gray-400" ]
        [ Svg.path
            [ SvgAttributes.d "M9 3.5a5.5 5.5 0 1 0 0 11 5.5 5.5 0 0 0 0-11ZM2 9a7 7 0 1 1 12.452 4.391l3.328 3.329a.75.75 0 1 1-1.06 1.06l-3.329-3.328A7 7 0 0 1 2 9Z"
            , SvgAttributes.clipRule "evenodd"
            , SvgAttributes.fillRule "evenodd"
            ]
            []
        ]


down : Html msg
down =
    Svg.svg [ SvgAttributes.viewBox "0 0 20 20", SvgAttributes.fill "currentColor", Attributes.attribute "data-slot" "icon", SvgAttributes.class "ml-2 size-5 text-gray-400" ]
        [ Svg.path
            [ SvgAttributes.d "M5.22 8.22a.75.75 0 0 1 1.06 0L10 11.94l3.72-3.72a.75.75 0 1 1 1.06 1.06l-4.25 4.25a.75.75 0 0 1-1.06 0L5.22 9.28a.75.75 0 0 1 0-1.06Z"
            , SvgAttributes.clipRule "evenodd"
            , SvgAttributes.fillRule "evenodd"
            ]
            []
        ]
