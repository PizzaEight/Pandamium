#> Removes the personal trigger entry for one home slot.
# Arguments: home, user_id
# NOTE: 'execute ... run function X with storage' cannot be parsed in this version,
# so the removal is delegated to a macro-free helper that reads the staged storage.
$execute if data storage pandamium:cache online_players[{id:$(user_id)}].dynamic_triggers[{home_slot:$(home_slot)}] run scoreboard players set #home.has_cache_entry variable 1
$execute unless data storage pandamium:cache online_players[{id:$(user_id)}].dynamic_triggers[{home_slot:$(home_slot)}] run scoreboard players set #home.has_cache_entry variable 0
$function pandamium:impl/database/cache/refresh_personal_home_trigger/remove_entry_if_cached {user_id:$(user_id),home_slot:$(home_slot)}
# drop the cache entry either way
$execute if data storage pandamium:cache online_players[{id:$(user_id)}].dynamic_triggers[{home_slot:$(home_slot)}] run data remove storage pandamium:cache online_players[{id:$(user_id)}].dynamic_triggers[{home_slot:$(home_slot)}]
