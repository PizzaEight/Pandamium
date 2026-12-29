#> Forces every client to drop and re-fetch a trigger objective's /trigger suggestions.
#> There is no per-player "un-enable", so the objective is removed (clears it from every
#> client's enabled-trigger set) and immediately re-added; the per-tick post line then
#> re-enables it next tick for eligible players only. Trade-off: ~1 tick where the trigger
#> is unavailable to everyone.
#> Arguments: alias, trigger_name
$scoreboard objectives remove $(alias)
$scoreboard objectives add $(alias) trigger {text:"$(alias)",extra:[{text:" -> $(trigger_name)",color:"gray"}]}