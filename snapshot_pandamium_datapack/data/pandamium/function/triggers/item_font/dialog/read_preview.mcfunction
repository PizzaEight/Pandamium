#> Re-reads the selected field's current text from the executor's own held item into
#> pandamium:temp item_font.preview_text (plus the <preview_has> flag). Per-player: this is
#> the same logic dialog/build uses, but re-run at click time so another player's dialog
#> build (which writes the same shared temp) can never bleed into this player's edit.
data remove storage pandamium:temp item_font.preview_item
data remove storage pandamium:temp item_font.preview_text
execute if items entity @s weapon.mainhand * run data modify storage pandamium:temp item_font.preview_item set from entity @s SelectedItem
execute unless items entity @s weapon.mainhand * if items entity @s weapon.offhand * run data modify storage pandamium:temp item_font.preview_item set from entity @s Inventory[{Slot:-1b}]
execute if score @s item_font.field matches 0 if data storage pandamium:temp item_font.preview_item.components."minecraft:custom_name" run data modify storage pandamium:temp item_font.preview_text set from storage pandamium:temp item_font.preview_item.components."minecraft:custom_name"
execute if score @s item_font.field matches 1 if data storage pandamium:temp item_font.preview_item.components."minecraft:lore"[0] run data modify storage pandamium:temp item_font.preview_text set from storage pandamium:temp item_font.preview_item.components."minecraft:lore"[0]
execute if score @s item_font.field matches 2 if data storage pandamium:temp item_font.preview_item.components."minecraft:lore"[1] run data modify storage pandamium:temp item_font.preview_text set from storage pandamium:temp item_font.preview_item.components."minecraft:lore"[1]
execute if score @s item_font.field matches 3 if data storage pandamium:temp item_font.preview_item.components."minecraft:lore"[2] run data modify storage pandamium:temp item_font.preview_text set from storage pandamium:temp item_font.preview_item.components."minecraft:lore"[2]
execute if score @s item_font.field matches 4 if data storage pandamium:temp item_font.preview_item.components."minecraft:lore"[3] run data modify storage pandamium:temp item_font.preview_text set from storage pandamium:temp item_font.preview_item.components."minecraft:lore"[3]
scoreboard players set <preview_has> variable 0
execute if data storage pandamium:temp item_font.preview_text run scoreboard players set <preview_has> variable 1
execute unless items entity @s weapon.* * run data modify storage pandamium:temp item_font.preview_text set value {text:"You are not holding an item",italic:true,color:"dark_gray"}
execute if score @s item_font.field matches 0 if items entity @s weapon.* * unless data storage pandamium:temp item_font.preview_text run data modify storage pandamium:temp item_font.preview_text set value {text:"(this item has no custom name)",italic:true,color:"dark_gray"}
execute if score @s item_font.field matches 1..4 if items entity @s weapon.* * unless data storage pandamium:temp item_font.preview_text run data modify storage pandamium:temp item_font.preview_text set value {text:"(this line is empty)",italic:true,color:"dark_gray"}