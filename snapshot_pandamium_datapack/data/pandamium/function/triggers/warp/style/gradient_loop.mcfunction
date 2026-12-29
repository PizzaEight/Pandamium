# Interpolates one char of warp_grad.work, appends {text:<char>,color:<interp hex>,selected styles} to warp_grad.out, recurses.
# Expects <warp.i>/<warp.max> (0-based), start/end RGB in <warp.start_*>/<warp.end_*>.
# Single char (max 0): solid start color.
scoreboard players operation <warp.r> variable = <warp.end_red> variable
scoreboard players operation <warp.r> variable -= <warp.start_red> variable
scoreboard players operation <warp.r> variable *= <warp.i> variable
execute if score <warp.max> variable matches 1.. run scoreboard players operation <warp.r> variable /= <warp.max> variable
scoreboard players operation <warp.r> variable += <warp.start_red> variable
scoreboard players operation <warp.g> variable = <warp.end_green> variable
scoreboard players operation <warp.g> variable -= <warp.start_green> variable
scoreboard players operation <warp.g> variable *= <warp.i> variable
execute if score <warp.max> variable matches 1.. run scoreboard players operation <warp.g> variable /= <warp.max> variable
scoreboard players operation <warp.g> variable += <warp.start_green> variable
scoreboard players operation <warp.b> variable = <warp.end_blue> variable
scoreboard players operation <warp.b> variable -= <warp.start_blue> variable
scoreboard players operation <warp.b> variable *= <warp.i> variable
execute if score <warp.max> variable matches 1.. run scoreboard players operation <warp.b> variable /= <warp.max> variable
scoreboard players operation <warp.b> variable += <warp.start_blue> variable
function pandamium:triggers/warp/style/rgb_to_hex
data modify storage pandamium:temp warp_grad.char set value {text:""}
data modify storage pandamium:temp warp_grad.char.text set string storage pandamium:temp warp_grad.work 0 1
data modify storage pandamium:temp warp_grad.char.color set from storage pandamium:temp warp_hex
# only write styles that are selected: unset styles are never written to the warp
execute if data storage pandamium:temp warp_input.bold run data modify storage pandamium:temp warp_grad.char.bold set value true
execute if data storage pandamium:temp warp_input.italic run data modify storage pandamium:temp warp_grad.char.italic set value true
execute if data storage pandamium:temp warp_input.underlined run data modify storage pandamium:temp warp_grad.char.underlined set value true
execute if data storage pandamium:temp warp_input.strikethrough run data modify storage pandamium:temp warp_grad.char.strikethrough set value true
data modify storage pandamium:temp warp_grad.out append from storage pandamium:temp warp_grad.char
data modify storage pandamium:temp warp_grad.work set string storage pandamium:temp warp_grad.work 1
scoreboard players add <warp.i> variable 1
execute unless data storage pandamium:temp warp_grad{work:""} run function pandamium:triggers/warp/style/gradient_loop
