module Main exposing (main)

import Browser
import Html exposing (Html, a, button, div, text)
import Html.Attributes as Attr
import Html.Events exposing (preventDefaultOn)
import Json.Decode
import Url


type alias Model =
    { count : Int }


initialModel : Model
initialModel =
    { count = 0 }


type Msg
    = Increment
    | Decrement
    | OnUrlRequest Browser.UrlRequest
    | OnUrlChange Url.Url


update : Msg -> Model -> ( Model, Cmd msg )
update msg model =
    case msg of
        Increment ->
            ( { model | count = model.count + 1 }, Cmd.none )

        Decrement ->
            ( { model | count = model.count - 1 }, Cmd.none )

        OnUrlRequest _ ->
            ( { model | count = model.count }, Cmd.none )

        OnUrlChange _ ->
            ( { model | count = model.count }, Cmd.none )


onClick : msg -> Html.Attribute msg
onClick msg =
    preventDefaultOn "click" (Json.Decode.succeed ( msg, True ))


view : Model -> Browser.Document Msg
view model =
    { body =
        [ a
            [ Attr.href "http://example.com/jacks-house"
            , onClick Increment
            ]
            [ text "+1" ]
        , div [] [ text <| String.fromInt model.count ]
        , a
            [ Attr.href "http://example.com/chez-jack"
            , onClick Decrement
            ]
            [ text "-1" ]
        ]
    , title = "Hi Jack"
    }


main : Program () Model Msg
main =
    Browser.application
        { init = \_ _ _ -> ( initialModel, Cmd.none )
        , view = view
        , update = update
        , subscriptions = \_ -> Sub.none
        , onUrlChange = OnUrlChange
        , onUrlRequest = OnUrlRequest
        }
