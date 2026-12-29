# Gradient start/end are identical: apply the start colour as a solid colour, preserving the line's
# structure (same model as solid_color) so characters can never be lost. Per-character data of the target
# style is dropped so the new colour shows through inheritance; the opposite style is kept in place.
# Bare strings/lists are wrapped into a compound so .color/.extra can be addressed (checked once here;
# the wrap itself runs unconditionally inside, so content can never be dropped halfway).
execute unless data storage pandamium:text result{} run function pandamium:impl/font/apply_style/wrap_bare
execute unless score @s font.color_target matches 1 run data remove storage pandamium:text result.extra[].color
execute unless score @s font.color_target matches 1 run data remove storage pandamium:text result.extra[].extra[].color
execute unless score @s font.color_target matches 1 run data remove storage pandamium:text result.extra[].extra[].extra[].color
execute if score @s font.color_target matches 1 run data remove storage pandamium:text result.extra[].shadow_color
execute if score @s font.color_target matches 1 run data remove storage pandamium:text result.extra[].extra[].shadow_color
execute if score @s font.color_target matches 1 run data remove storage pandamium:text result.extra[].extra[].extra[].shadow_color
execute store result storage pandamium:local functions."pandamium:impl/font/*".red int 1 run scoreboard players get <start_red> variable
execute store result storage pandamium:local functions."pandamium:impl/font/*".green int 1 run scoreboard players get <start_green> variable
execute store result storage pandamium:local functions."pandamium:impl/font/*".blue int 1 run scoreboard players get <start_blue> variable
function pandamium:impl/font/custom_styles/gradient/get_color/main with storage pandamium:local functions."pandamium:impl/font/*"
execute if score @s font.color_target matches 1 run scoreboard players operation <red> variable = <start_red> variable
execute if score @s font.color_target matches 1 run scoreboard players operation <green> variable = <start_green> variable
execute if score @s font.color_target matches 1 run scoreboard players operation <blue> variable = <start_blue> variable
execute if score @s font.color_target matches 1 run function pandamium:impl/font/apply_style/shadow/compose_rgb
execute if score @s font.color_target matches 1 run return run function pandamium:impl/font/apply_style/shadow/set {ns:"pandamium:text",path:"result.shadow_color"}
data modify storage pandamium:text result.color set from storage pandamium:local functions."pandamium:impl/font/*".color
