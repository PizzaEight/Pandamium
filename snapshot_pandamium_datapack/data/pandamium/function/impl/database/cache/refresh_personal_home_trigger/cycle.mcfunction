#> Cycles the home alias staged in the parent's local-function storage so every online
#> client refreshes its /trigger suggestions.
#> Arguments: plain_name (from the refresh_personal_home_trigger/main local storage)
data modify storage pandamium:temp home_cycle set value {trigger_name:"home"}
$data modify storage pandamium:temp home_cycle.alias set value "home.$(plain_name)"
function pandamium:impl/dynamic_triggers/cycle_objective/main with storage pandamium:temp home_cycle
data remove storage pandamium:temp home_cycle