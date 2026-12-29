#> Enables the warp alias flag for one trusted player.
# Arguments: alias, id
$scoreboard players set @a[scores={id=$(id)}] dynamic_trigger_enabled.$(alias) 1
