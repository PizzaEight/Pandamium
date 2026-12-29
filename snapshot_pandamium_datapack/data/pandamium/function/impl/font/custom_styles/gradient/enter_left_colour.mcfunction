scoreboard players set <colour> variable -100
execute if score @s item_font matches -199..-101 run scoreboard players operation <colour> variable -= @s item_font
execute if score @s sign_font matches -199..-101 run scoreboard players operation <colour> variable -= @s sign_font
function pandamium:impl/font/get_colour
execute store result score <red> variable run data get storage pandamium:temp colour.rgb[0]
execute store result score <green> variable run data get storage pandamium:temp colour.rgb[1]
execute store result score <blue> variable run data get storage pandamium:temp colour.rgb[2]
scoreboard players operation @s font.gradient.left_colour = <red> variable
scoreboard players operation @s font.gradient.left_colour *= #256 constant
scoreboard players operation @s font.gradient.left_colour += <green> variable
scoreboard players operation @s font.gradient.left_colour *= #256 constant
scoreboard players operation @s font.gradient.left_colour += <blue> variable
# Chat-menu feedback only: while the dialog is open, the rebuild that follows is the confirmation.
execute unless score @s font.dialog_active matches 1 run tellraw @s [{text:"[Font]",color:"dark_green"},{text:" Set left colour to ",color:"green",extra:[{storage:"pandamium:temp",nbt:"colour.name",interpret:true},"!"]}]
