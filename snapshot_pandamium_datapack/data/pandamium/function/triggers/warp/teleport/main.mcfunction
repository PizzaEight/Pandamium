# Teleports to a shared warp by decoding the `warp` score into an index.
# Offsets: -100000x, -1000000x, -10000000x for 1/2/3-digit indices.
scoreboard players operation <warp.index> variable = @s warp
scoreboard players operation <warp.index> variable *= #-1 constant
execute if score @s warp matches -100009..-100000 run scoreboard players remove <warp.index> variable 100000
execute if score @s warp matches -1000099..-1000010 run scoreboard players remove <warp.index> variable 1000000
execute if score @s warp matches -10000999..-10000100 run scoreboard players remove <warp.index> variable 10000000
execute store result storage pandamium:temp warp.index int 1 run scoreboard players get <warp.index> variable
execute store result storage pandamium:temp warp.viewer int 1 run scoreboard players get @s id
function pandamium:triggers/warp/teleport/impl with storage pandamium:temp warp
