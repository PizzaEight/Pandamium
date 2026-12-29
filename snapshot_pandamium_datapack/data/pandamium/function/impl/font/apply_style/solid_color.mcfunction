# Applies the picked palette colour (pandamium:temp colour.literal) to the line, preserving its structure.
# Text target: per-character colours are dropped so the new colour shows through inheritance; everything else
# (text, extra layout, styles, shadow data) is kept in place, so characters can never be lost.
# Shadow target: per-character shadow colours are dropped and the palette colour is written as the shadow
# (keeping the line's current opacity); text colours are kept.
# Bare strings/lists are wrapped into a compound so .color/.extra can be addressed (checked once here;
# the wrap itself runs unconditionally inside, so content can never be dropped halfway).
execute unless data storage pandamium:text result{} run function pandamium:impl/font/apply_style/wrap_bare
execute if score @s font.color_target matches 1 run function pandamium:impl/font/apply_style/shadow/get {ns:"pandamium:text",path:"result.shadow_color"}
execute unless score @s font.color_target matches 1 run data remove storage pandamium:text result.extra[].color
execute unless score @s font.color_target matches 1 run data remove storage pandamium:text result.extra[].extra[].color
execute unless score @s font.color_target matches 1 run data remove storage pandamium:text result.extra[].extra[].extra[].color
execute if score @s font.color_target matches 1 run data remove storage pandamium:text result.extra[].shadow_color
execute if score @s font.color_target matches 1 run data remove storage pandamium:text result.extra[].extra[].shadow_color
execute if score @s font.color_target matches 1 run data remove storage pandamium:text result.extra[].extra[].extra[].shadow_color
execute if score @s font.color_target matches 1 run return run function pandamium:impl/font/apply_style/shadow/apply_palette
data modify storage pandamium:text result.color set from storage pandamium:temp colour.literal
return 1