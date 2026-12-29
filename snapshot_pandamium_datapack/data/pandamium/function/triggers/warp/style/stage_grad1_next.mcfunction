# Stages grad1 from the stashed pick, then rebuilds the open editor (Gradient button tints to this color).
# Reads pandamium:temp warp_grad1 {pick, desc?} directly; desc flag selects the description editor.
execute store result score <warp.grad_pick> variable run data get storage pandamium:temp warp_grad1.pick
execute store success score <warp.grad_desc> variable run data get storage pandamium:temp warp_grad1.desc
scoreboard players operation @s warp.grad1 = <warp.grad_pick> variable
scoreboard players set @s warp.color 0
scoreboard players set @s warp.grad_pick 1
data remove storage pandamium:temp warp_grad1
execute if score <warp.grad_desc> variable matches 1 run return run function pandamium:triggers/warp/description/show
function pandamium:triggers/warp/name/show