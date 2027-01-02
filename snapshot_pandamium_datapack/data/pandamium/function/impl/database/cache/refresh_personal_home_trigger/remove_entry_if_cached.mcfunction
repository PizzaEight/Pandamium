#> Removes the shared alias target for the cached entry, when it exists.
# Arguments: user_id, home_slot. The matched cache entry is copied to temp so
# remove_alias_target can consume it safely.
execute if score #home.has_cache_entry variable matches 0 run return 0
$data modify storage pandamium:temp remove_trigger_entry set from storage pandamium:cache online_players[{id:$(user_id)}].dynamic_triggers[{home_slot:$(home_slot)}]
# remove_alias_target cycles the alias before removing the target/pruning the alias,
# so the stale suggestion is dropped before the target is gone.
function pandamium:impl/dynamic_triggers/remove_alias_target/main with storage pandamium:temp remove_trigger_entry
data remove storage pandamium:temp remove_trigger_entry
return 1
