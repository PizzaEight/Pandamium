#> Iterates the warp's trusted list, enabling the alias flag for each player.
# Arguments: alias, owner, index
$execute unless data storage pandamium:global player_warps[{owner:$(owner)}].trusted[$(index)] run return 0
data modify storage pandamium:temp warp_ef1 set value {}
$data modify storage pandamium:temp warp_ef1.alias set value "$(alias)"
# guard: a trusted entry can be a bare {} placeholder with no id; enable_one needs a real
# id for its selector macro, so only call it when the entry has one. The loop always advances.
$execute store result score <warp.ef_has_id> variable if data storage pandamium:global player_warps[{owner:$(owner)}].trusted[$(index)].id
$execute store result storage pandamium:temp warp_ef1.id int 1 run data get storage pandamium:global player_warps[{owner:$(owner)}].trusted[$(index)].id
execute if score <warp.ef_has_id> variable matches 1 run function pandamium:impl/warp_triggers/ensure/enable_one with storage pandamium:temp warp_ef1
scoreboard players set <warp.ef_next> variable 0
$scoreboard players set <warp.ef_next> variable $(index)
scoreboard players add <warp.ef_next> variable 1
execute store result storage pandamium:temp warp_ef.index int 1 run scoreboard players get <warp.ef_next> variable
function pandamium:impl/warp_triggers/ensure/enable_loop with storage pandamium:temp warp_ef
