#> Interpolates one char of namehome_grad.work, appends {text:<char>,color:<interp hex>,selected styles} to namehome_grad.out, recurses.
# Expects <home.i>/<home.max> (0-based), start/end RGB in <home.start_*>/<home.end_*>.
# Single char (max 0): solid start color.
scoreboard players operation <home.r> variable = <home.end_red> variable
scoreboard players operation <home.r> variable -= <home.start_red> variable
scoreboard players operation <home.r> variable *= <home.i> variable
execute if score <home.max> variable matches 1.. run scoreboard players operation <home.r> variable /= <home.max> variable
scoreboard players operation <home.r> variable += <home.start_red> variable
scoreboard players operation <home.g> variable = <home.end_green> variable
scoreboard players operation <home.g> variable -= <home.start_green> variable
scoreboard players operation <home.g> variable *= <home.i> variable
execute if score <home.max> variable matches 1.. run scoreboard players operation <home.g> variable /= <home.max> variable
scoreboard players operation <home.g> variable += <home.start_green> variable
scoreboard players operation <home.b> variable = <home.end_blue> variable
scoreboard players operation <home.b> variable -= <home.start_blue> variable
scoreboard players operation <home.b> variable *= <home.i> variable
execute if score <home.max> variable matches 1.. run scoreboard players operation <home.b> variable /= <home.max> variable
scoreboard players operation <home.b> variable += <home.start_blue> variable
function pandamium:triggers/namehome/edit/rgb_to_hex
data modify storage pandamium:temp namehome_grad.char set value {text:""}
data modify storage pandamium:temp namehome_grad.char.text set string storage pandamium:temp namehome_grad.work 0 1
data modify storage pandamium:temp namehome_grad.char.color set from storage pandamium:temp namehome_hex
# only write styles that are selected: unset styles are never written to the home
execute if data storage pandamium:temp namehome_style.bold run data modify storage pandamium:temp namehome_grad.char.bold set value true
execute if data storage pandamium:temp namehome_style.italic run data modify storage pandamium:temp namehome_grad.char.italic set value true
execute if data storage pandamium:temp namehome_style.underlined run data modify storage pandamium:temp namehome_grad.char.underlined set value true
execute if data storage pandamium:temp namehome_style.strikethrough run data modify storage pandamium:temp namehome_grad.char.strikethrough set value true
data modify storage pandamium:temp namehome_grad.out append from storage pandamium:temp namehome_grad.char
data modify storage pandamium:temp namehome_grad.work set string storage pandamium:temp namehome_grad.work 1
scoreboard players add <home.i> variable 1
execute unless data storage pandamium:temp namehome_grad{work:""} run function pandamium:triggers/namehome/edit/gradient_loop
