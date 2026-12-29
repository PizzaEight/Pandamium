# Writes item_font.preview_text back to the held item's custom_name or selected lore line.
# Mirrors the item write-back in dialog/apply.mcfunction, but persists the colour-styled
# preview text instead of the typed replacement text.
execute store success score <font_dialog.mainhand> variable if items entity @s weapon.mainhand *
execute if score <font_dialog.mainhand> variable matches 1 in pandamium:staff_world run item replace block 5 0 0 contents from entity @s weapon.mainhand
execute if score <font_dialog.mainhand> variable matches 0 in pandamium:staff_world run item replace block 5 0 0 contents from entity @s weapon.offhand
execute if score @s item_font.field matches 0 in pandamium:staff_world run data modify block 5 0 0 item.components."minecraft:custom_name" set from storage pandamium:temp item_font.preview_text
execute if score @s item_font.field matches 1 in pandamium:staff_world run data modify block 5 0 0 item.components."minecraft:lore"[0] set from storage pandamium:temp item_font.preview_text
execute if score @s item_font.field matches 2 in pandamium:staff_world run data modify block 5 0 0 item.components."minecraft:lore"[1] set from storage pandamium:temp item_font.preview_text
execute if score @s item_font.field matches 3 in pandamium:staff_world run data modify block 5 0 0 item.components."minecraft:lore"[2] set from storage pandamium:temp item_font.preview_text
execute if score @s item_font.field matches 4 in pandamium:staff_world run data modify block 5 0 0 item.components."minecraft:lore"[3] set from storage pandamium:temp item_font.preview_text
execute if score <font_dialog.mainhand> variable matches 1 in pandamium:staff_world run item replace entity @s weapon.mainhand from block 5 0 0 contents
execute if score <font_dialog.mainhand> variable matches 0 in pandamium:staff_world run item replace entity @s weapon.offhand from block 5 0 0 contents
