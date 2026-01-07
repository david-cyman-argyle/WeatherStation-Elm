module Tailwind.Elements exposing (dialog, dialogBackdrop, dialogPanel, dropdown, menu)

-- Imports

import Html exposing (Html)



-- Functions


dialog : List (Html.Attribute msg) -> List (Html msg) -> Html msg
dialog =
    Html.node "el-dialog"


dialogBackdrop : List (Html.Attribute msg) -> List (Html msg) -> Html msg
dialogBackdrop =
    Html.node "el-dialog-backdrop"


dialogPanel : List (Html.Attribute msg) -> List (Html msg) -> Html msg
dialogPanel =
    Html.node "el-dialog-panel"


dropdown : List (Html.Attribute msg) -> List (Html msg) -> Html msg
dropdown =
    Html.node "el-dropdown"


menu : List (Html.Attribute msg) -> List (Html msg) -> Html msg
menu =
    Html.node "el-menu"
