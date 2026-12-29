# Cycles the old warp alias after a rename, so clients refresh /trigger suggestions.
data modify storage pandamium:temp warp_cycle.alias set from storage pandamium:temp warp_triggers.old_alias
function pandamium:impl/dynamic_triggers/cycle_objective/main with storage pandamium:temp warp_cycle
