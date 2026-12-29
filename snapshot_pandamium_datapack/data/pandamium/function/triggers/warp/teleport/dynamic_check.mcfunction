# Access check for dynamic warp triggers: the owner or a trusted player only.
# Arguments: owner, viewer
scoreboard players set <warp.dv> variable 0
scoreboard players set <warp.downer> variable 0
$scoreboard players set <warp.dv> variable $(viewer)
$scoreboard players set <warp.downer> variable $(owner)
execute if score <warp.dv> variable = <warp.downer> variable run return run function pandamium:triggers/warp/teleport/dynamic_go
$execute store result score <warp.dtrusted> variable if data storage pandamium:global player_warps[{owner:$(owner)}].trusted[{id:$(viewer)}]
execute if score <warp.dtrusted> variable matches 1 run return run function pandamium:triggers/warp/teleport/dynamic_go
tellraw @s [{text:"[Warp] ",color:"dark_red"},{text:"You do not have access to that warp.",color:"red"}]
