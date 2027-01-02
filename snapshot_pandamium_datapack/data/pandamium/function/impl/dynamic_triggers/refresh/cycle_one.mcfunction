#> Arguments: index (supplied through storage)
$data modify storage pandamium:temp dynamic_refresh.current set from storage pandamium:dynamic_triggers:data aliases[$(index)]
function pandamium:impl/dynamic_triggers/cycle_objective/main with storage pandamium:temp dynamic_refresh.current