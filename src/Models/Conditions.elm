module Models.Conditions exposing (Conditions, init)

-- Imports

import API.Conditions
import Values.Temperature as Temperature exposing (Temperature)



-- Types


type alias Conditions =
    { temperature : Temperature }



-- Functions


init : API.Conditions.Conditions -> Conditions
init apiConditions =
    { temperature = Temperature.init apiConditions.temperature
    }
