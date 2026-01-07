port module Ports exposing (connectWebSocket, fetchCount, onCountReceived, onWebSocketText, saveCount)


port saveCount : Int -> Cmd msg


port fetchCount : () -> Cmd msg


port onCountReceived : (Maybe Int -> msg) -> Sub msg


port connectWebSocket : () -> Cmd msg


port onWebSocketText : (String -> msg) -> Sub msg
