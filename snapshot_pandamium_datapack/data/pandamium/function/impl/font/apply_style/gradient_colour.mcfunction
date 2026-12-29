execute unless score @s font.gradient.left_colour matches 0.. run scoreboard players set <valid_option> variable 0
# Dialog: flag <returned> so callers stop before a rebuild would overwrite the notice, then show the
# warning in-dialog, routed to whichever font dialog is open; chat keeps the tellraw below.
execute unless score @s font.gradient.left_colour matches 0.. if score @s font.dialog_active matches 1 run scoreboard players set <returned> variable 1
execute unless score @s font.gradient.left_colour matches 0.. if score @s font.dialog_active matches 1 if score @s font.dialog_source matches 3 run return run function pandamium:triggers/mail/dialog/show_error {message:"Select a gradient start colour first!",return_score:-23}
execute unless score @s font.gradient.left_colour matches 0.. if score @s font.dialog_active matches 1 if score @s font.dialog_source matches 2 run return run function pandamium:triggers/font_dialog/sign_warning {text:"You must select a left colour first!"}
execute unless score @s font.gradient.left_colour matches 0.. if score @s font.dialog_active matches 1 run return run function pandamium:triggers/font_dialog/item_warning {text:"You must select a left colour first!"}
execute unless score @s font.gradient.left_colour matches 0.. run return run execute store success score <returned> variable run tellraw @s [{text:"[Font]",color:"dark_red"},{text:" You must select a left colour first!",color:"red"}]
execute store result score <end_red> variable run data get storage pandamium:temp colour.rgb[0]
execute store result score <end_green> variable run data get storage pandamium:temp colour.rgb[1]
execute store result score <end_blue> variable run data get storage pandamium:temp colour.rgb[2]
execute store result score <start_red> variable store result score <start_green> variable store result score <start_blue> variable run scoreboard players get @s font.gradient.left_colour
scoreboard players operation <start_red> variable /= #65536 constant
scoreboard players operation <start_green> variable /= #256 constant
scoreboard players operation <start_green> variable %= #256 constant
scoreboard players operation <start_blue> variable %= #256 constant
function pandamium:impl/font/custom_styles/gradient/main
