#> Forces every client to drop and re-fetch a trigger objective's /trigger suggestions.
#> There is no per-player "un-enable", so the objective is removed (clears it from every
#> client's enabled-trigger set) and immediately re-added; the per-tick post line then
#> re-enables it next tick for eligible players only. Trade-off: ~1 tick where the trigger
#> is unavailable to everyone.
#> Arguments: alias, trigger_name
#> Re-add missing objectives for valid aliases, and cycle valid ones so clients
#> refresh their /trigger suggestions. Invalid/pruned aliases are left untouched:
#> they have no post entry/targets, so neither the remove nor the re-add runs and
#> an orphan objective is never resurrected.
$scoreboard players set dyn_cycle_tmp global 0
$execute if data storage pandamium.dynamic_triggers:data macros.post.entries[{alias:"$(alias)"}] run $execute if data storage pandamium.dynamic_triggers:data aliases[{alias:"$(alias)"}].targets[0] run scoreboard players set dyn_cycle_tmp global 1
$execute if score dyn_cycle_tmp global matches 1 run scoreboard objectives remove $(alias)
$execute if score dyn_cycle_tmp global matches 1 run scoreboard objectives add $(alias) trigger {text:"$(alias)",extra:[{text:" -> $(trigger_name)",color:"gray"}]}