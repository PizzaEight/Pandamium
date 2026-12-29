#> Disables the warp alias flag for one player (trust revoked).
#> Arguments: alias, id
$scoreboard players set @a[scores={id=$(id)}] dynamic_trigger_enabled.$(alias) 0
# Force every client to drop this trigger from its /trigger suggestion list (the per-tick
# post line then re-enables it next tick for flag=1 players: owner + remaining trusted).
data modify storage pandamium:temp warp_dis_cycle set value {trigger_name:"warp"}
data modify storage pandamium:temp warp_dis_cycle.alias set from storage pandamium:temp warp_dis.alias
function pandamium:impl/dynamic_triggers/cycle_objective/main with storage pandamium:temp warp_dis_cycle
data remove storage pandamium:temp warp_dis_cycle