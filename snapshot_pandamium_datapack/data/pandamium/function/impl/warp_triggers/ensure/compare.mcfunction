#> Sets <warp.skip> = 1 when the warp's stored trigger already matches the alias.
# Arguments: alias
# The stored alias matching is not enough: load.mcfunction wipes all registered aliases on
# every reload/restart, while player_warps.trigger_uuid/trigger_alias survive. Only skip the
# rebuild when the alias is ALSO still live in pandamium.dynamic_triggers:data; otherwise the
# trigger must be re-registered (remove_target is a no-op when the uuid is already gone).
scoreboard players set <warp.skip> variable 0
$execute store result score <warp.alias_live> variable if data storage pandamium.dynamic_triggers:data aliases[{alias:"$(alias)"}]
execute if score <warp.alias_live> variable matches 0 run return 0
$execute if data storage pandamium:temp warp_triggers{has_old:1,old_alias:"$(alias)"} run scoreboard players set <warp.skip> variable 1
