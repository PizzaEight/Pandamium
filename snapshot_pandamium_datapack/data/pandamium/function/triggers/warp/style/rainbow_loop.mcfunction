# Colors one char of warp_grad.work with the item_font rainbow position, then recurses.
# Expects <warp.i>/<warp.max> (0-based, max 1..), kept styles in warp_input.
scoreboard players operation <warp.range> variable = <warp.i> variable
scoreboard players operation <warp.range> variable *= #500 constant
execute store result score <warp.rise> variable run scoreboard players operation <warp.range> variable /= <warp.max> variable
scoreboard players operation <warp.rise> variable %= #100 constant
scoreboard players operation <warp.rise> variable *= #255 constant
execute store result score <warp.fall> variable run scoreboard players operation <warp.rise> variable /= #100 constant
scoreboard players operation <warp.fall> variable *= #-1 constant
scoreboard players add <warp.fall> variable 255
scoreboard players set <warp.r> variable 255
execute if score <warp.range> variable matches 100..199 run scoreboard players operation <warp.r> variable = <warp.fall> variable
execute if score <warp.range> variable matches 200..399 run scoreboard players set <warp.r> variable 0
execute if score <warp.range> variable matches 400..499 run scoreboard players operation <warp.r> variable = <warp.rise> variable
scoreboard players set <warp.g> variable 0
execute if score <warp.range> variable matches 0..99 run scoreboard players operation <warp.g> variable = <warp.rise> variable
execute if score <warp.range> variable matches 100..299 run scoreboard players set <warp.g> variable 255
execute if score <warp.range> variable matches 300..399 run scoreboard players operation <warp.g> variable = <warp.fall> variable
scoreboard players set <warp.b> variable 0
execute if score <warp.range> variable matches 200..299 run scoreboard players operation <warp.b> variable = <warp.rise> variable
execute if score <warp.range> variable matches 300..500 run scoreboard players set <warp.b> variable 255
function pandamium:triggers/warp/style/rgb_to_hex
data modify storage pandamium:temp warp_grad.char set value {text:""}
data modify storage pandamium:temp warp_grad.char.text set string storage pandamium:temp warp_grad.work 0 1
data modify storage pandamium:temp warp_grad.char.color set from storage pandamium:temp warp_hex
execute if data storage pandamium:temp warp_input.bold run data modify storage pandamium:temp warp_grad.char.bold set value true
execute if data storage pandamium:temp warp_input.italic run data modify storage pandamium:temp warp_grad.char.italic set value true
execute if data storage pandamium:temp warp_input.underlined run data modify storage pandamium:temp warp_grad.char.underlined set value true
execute if data storage pandamium:temp warp_input.strikethrough run data modify storage pandamium:temp warp_grad.char.strikethrough set value true
data modify storage pandamium:temp warp_grad.out append from storage pandamium:temp warp_grad.char
data modify storage pandamium:temp warp_grad.work set string storage pandamium:temp warp_grad.work 1
scoreboard players add <warp.i> variable 1
execute unless data storage pandamium:temp warp_grad{work:""} run function pandamium:triggers/warp/style/rainbow_loop
