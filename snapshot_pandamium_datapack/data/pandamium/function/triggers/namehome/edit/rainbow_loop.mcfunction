#> Colors one char of namehome_grad.work with the item_font rainbow position, then recurses.
# Expects <home.i>/<home.max> (0-based, max 1..), kept styles in namehome_style.
scoreboard players operation <home.range> variable = <home.i> variable
scoreboard players operation <home.range> variable *= #500 constant
execute store result score <home.rise> variable run scoreboard players operation <home.range> variable /= <home.max> variable
scoreboard players operation <home.rise> variable %= #100 constant
scoreboard players operation <home.rise> variable *= #255 constant
execute store result score <home.fall> variable run scoreboard players operation <home.rise> variable /= #100 constant
scoreboard players operation <home.fall> variable *= #-1 constant
scoreboard players add <home.fall> variable 255
scoreboard players set <home.r> variable 255
execute if score <home.range> variable matches 100..199 run scoreboard players operation <home.r> variable = <home.fall> variable
execute if score <home.range> variable matches 200..399 run scoreboard players set <home.r> variable 0
execute if score <home.range> variable matches 400..499 run scoreboard players operation <home.r> variable = <home.rise> variable
scoreboard players set <home.g> variable 0
execute if score <home.range> variable matches 0..99 run scoreboard players operation <home.g> variable = <home.rise> variable
execute if score <home.range> variable matches 100..299 run scoreboard players set <home.g> variable 255
execute if score <home.range> variable matches 300..399 run scoreboard players operation <home.g> variable = <home.fall> variable
scoreboard players set <home.b> variable 0
execute if score <home.range> variable matches 200..299 run scoreboard players operation <home.b> variable = <home.rise> variable
execute if score <home.range> variable matches 300..500 run scoreboard players set <home.b> variable 255
function pandamium:triggers/namehome/edit/rgb_to_hex
data modify storage pandamium:temp namehome_grad.char set value {text:""}
data modify storage pandamium:temp namehome_grad.char.text set string storage pandamium:temp namehome_grad.work 0 1
data modify storage pandamium:temp namehome_grad.char.color set from storage pandamium:temp namehome_hex
execute if data storage pandamium:temp namehome_style.bold run data modify storage pandamium:temp namehome_grad.char.bold set value true
execute if data storage pandamium:temp namehome_style.italic run data modify storage pandamium:temp namehome_grad.char.italic set value true
execute if data storage pandamium:temp namehome_style.underlined run data modify storage pandamium:temp namehome_grad.char.underlined set value true
execute if data storage pandamium:temp namehome_style.strikethrough run data modify storage pandamium:temp namehome_grad.char.strikethrough set value true
data modify storage pandamium:temp namehome_grad.out append from storage pandamium:temp namehome_grad.char
data modify storage pandamium:temp namehome_grad.work set string storage pandamium:temp namehome_grad.work 1
scoreboard players add <home.i> variable 1
execute unless data storage pandamium:temp namehome_grad{work:""} run function pandamium:triggers/namehome/edit/rainbow_loop
