# Dialog [Clear] (Apply To row): strips text + shadow colours from the selected line, keeping text,
# styles and font. Reuses the style pipeline (style 34) so name/lore routing matches every other style button.
execute unless items entity @s weapon.* * run return run function pandamium:triggers/font_dialog/item_warning {text:"You are not holding an item!"}
scoreboard players set @s item_font -1034
execute if score @s item_font.field matches 1..4 run return run function pandamium:triggers/item_font/dialog/apply_style_lore
return run function pandamium:triggers/item_font/modify_name/main
