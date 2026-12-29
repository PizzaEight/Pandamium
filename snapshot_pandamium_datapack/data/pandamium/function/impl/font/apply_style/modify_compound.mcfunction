## Styles
# Styles are always applied to the target item/sign text component (storage pandamium:text result).
# bold (dialog toggles; print menu sets)
execute if score <style> variable matches 1 if score @s font.dialog_active matches 1 if data storage pandamium:text result.bold run return run data remove storage pandamium:text result.bold
execute if score <style> variable matches 1 run return run data modify storage pandamium:text result.bold set value true
# italic
# Mail text does not inherit the italic default used by item names/lore, so toggle it like normal chat text.
execute if score <style> variable matches 2 if score @s font.dialog_active matches 1 if score @s font.dialog_source matches 3 if data storage pandamium:text result.italic run return run data remove storage pandamium:text result.italic
execute if score <style> variable matches 2 if score @s font.dialog_active matches 1 if score @s font.dialog_source matches 3 unless data storage pandamium:text result.italic run return run data modify storage pandamium:text result.italic set value true
# item_font dialog: names/lore default to italic, so toggle an italic:false override instead
execute if score <style> variable matches 2 if score @s font.dialog_active matches 1 if score @s item_font matches ..-1 unless data storage pandamium:text result.italic run return run data modify storage pandamium:text result.italic set value false
execute if score <style> variable matches 2 if score @s font.dialog_active matches 1 if score @s item_font matches ..-1 run return run data remove storage pandamium:text result.italic
# sign_font dialog: default is not italic, so toggle italic:true
execute if score <style> variable matches 2 if score @s font.dialog_active matches 1 unless score @s item_font matches ..-1 if data storage pandamium:text result.italic run return run data remove storage pandamium:text result.italic
# print menu (non-dialog): existing behaviour
execute if score <style> variable matches 2 if score @s item_font matches ..-1 run return run data remove storage pandamium:text result.italic
execute if score <style> variable matches 2 unless score @s item_font matches ..-1 run return run data modify storage pandamium:text result.italic set value true
# underlined (dialog toggles; print menu sets)
execute if score <style> variable matches 3 if score @s font.dialog_active matches 1 if data storage pandamium:text result.underlined run return run data remove storage pandamium:text result.underlined
execute if score <style> variable matches 3 run return run data modify storage pandamium:text result.underlined set value true
# strikethrough (dialog toggles; print menu sets)
execute if score <style> variable matches 4 if score @s font.dialog_active matches 1 if data storage pandamium:text result.strikethrough run return run data remove storage pandamium:text result.strikethrough
execute if score <style> variable matches 4 run return run data modify storage pandamium:text result.strikethrough set value true
# obfuscated (dialog toggles; print menu sets)
execute if score <style> variable matches 5 if score @s font.dialog_active matches 1 if data storage pandamium:text result.obfuscated run return run data remove storage pandamium:text result.obfuscated
execute if score <style> variable matches 5 run return run data modify storage pandamium:text result.obfuscated set value true
# disable booleans
execute if score <style> variable matches 11 run return run data remove storage pandamium:text result.bold
execute if score <style> variable matches 12 if score @s item_font matches ..-1 run return run data modify storage pandamium:text result.italic set value false
execute if score <style> variable matches 12 unless score @s item_font matches ..-1 run return run data remove storage pandamium:text result.italic
execute if score <style> variable matches 13 run return run data remove storage pandamium:text result.underlined
execute if score <style> variable matches 14 run return run data remove storage pandamium:text result.strikethrough
execute if score <style> variable matches 15 run return run data remove storage pandamium:text result.obfuscated
# fonts
execute if score <style> variable matches 21 run return run data remove storage pandamium:text result.font
execute if score <style> variable matches 22 run return run data modify storage pandamium:text result.font set value "minecraft:uniform"
execute if score <style> variable matches 23 run return run data modify storage pandamium:text result.font set value "minecraft:alt"
execute if score <style> variable matches 24 run return run data modify storage pandamium:text result.font set value "minecraft:illageralt"
# custom fonts
execute if score <style> variable matches 31 run return run function pandamium:impl/font/custom_styles/reset
execute if score <style> variable matches 32 run return run function pandamium:impl/font/custom_styles/rainbow/main
# clear text + shadow colours (Apply To row [Clear])
execute if score <style> variable matches 34 run return run function pandamium:impl/font/apply_style/clear_colors
## Colours
scoreboard players operation <colour> variable = <style> variable
scoreboard players operation <colour> variable %= #100 constant
# solid
execute if score <style> variable matches 101..199 run function pandamium:impl/font/get_colour
execute if score <style> variable matches 101..199 if score <valid_option> variable matches 1 run return run function pandamium:impl/font/apply_style/solid_color
# gradient
execute if score <style> variable matches 201..299 run function pandamium:impl/font/get_colour
execute if score <style> variable matches 201..299 if score <valid_option> variable matches 1 run return run function pandamium:impl/font/apply_style/gradient_colour
## Else
return -1
