# Removes a trusted player by decoding the `warp` score.
execute store result storage pandamium:temp warp.owner int 1 run scoreboard players get @s id
scoreboard players operation <warp.index> variable = @s warp
scoreboard players operation <warp.index> variable *= #-1 constant
execute if score @s warp matches -3000009..-3000000 run scoreboard players remove <warp.index> variable 3000000
execute if score @s warp matches -30000099..-30000010 run scoreboard players remove <warp.index> variable 30000000
execute if score @s warp matches -300000999..-300000100 run scoreboard players remove <warp.index> variable 300000000
execute store result storage pandamium:temp warp.index int 1 run scoreboard players get <warp.index> variable
function pandamium:triggers/warp/players/remove_impl with storage pandamium:temp warp
