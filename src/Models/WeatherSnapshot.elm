module Models.WeatherSnapshot exposing (WeatherSnapshot, init)

-- Imports

import API.WeatherSnapshot
import Models.Conditions as Conditions exposing (Conditions)



-- Types


type alias WeatherSnapshot =
    { conditions : Conditions }



-- Functions


init : API.WeatherSnapshot.WeatherSnapshot -> WeatherSnapshot
init apiSnapshot =
    { conditions = Conditions.init apiSnapshot.conditions
    }
