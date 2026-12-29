execute unless items entity @s weapon.* * run return run function pandamium:triggers/font_dialog/item_warning {text:"You are not holding an item!"}
execute store success score <mainhand> variable if items entity @s weapon.mainhand *
execute if score <mainhand> variable matches 1 in pandamium:staff_world run item replace block 5 0 0 contents from entity @s weapon.mainhand
execute if score <mainhand> variable matches 0 in pandamium:staff_world run item replace block 5 0 0 contents from entity @s weapon.offhand
execute in pandamium:staff_world run item modify block 5 0 0 contents pandamium:extend_custom_item
execute in pandamium:staff_world if items block 5 0 0 contents *[custom_data~{pandamium:{font:{cannot_modify:{all:1b}}}}] run return run function pandamium:triggers/font_dialog/item_warning {text:"You may not modify this item!"}
execute in pandamium:staff_world if items block 5 0 0 contents *[custom_data~{pandamium:{font:{cannot_modify:{lore:1b}}}}] run return run function pandamium:triggers/font_dialog/item_warning {text:"You may not modify this item's lore!"}
execute in pandamium:staff_world if data block 5 0 0 item.components."minecraft:custom_data".pandamium.stored_mob run return run function pandamium:triggers/font_dialog/item_warning {text:"You may not modify this item's lore!"}
function pandamium:triggers/font_dialog/is_guidebook
execute if score <is_guidebook> variable matches 1 run return run function pandamium:triggers/font_dialog/item_warning {text:"You may not modify this item!"}
execute if score <mainhand> variable matches 1 in pandamium:staff_world run item replace block 5 0 0 contents from entity @s weapon.mainhand
execute if score <mainhand> variable matches 0 in pandamium:staff_world run item replace block 5 0 0 contents from entity @s weapon.offhand
# Refuse styles/fonts on a lore line that doesn't exist yet: the pad below would silently create an empty styled line.
execute in pandamium:staff_world if score @s item_font.field matches 1 unless data block 5 0 0 item.components."minecraft:lore"[0] run return run function pandamium:triggers/font_dialog/item_warning {text:"That line is empty! Type some text before applying a style or font."}
execute in pandamium:staff_world if score @s item_font.field matches 2 unless data block 5 0 0 item.components."minecraft:lore"[1] run return run function pandamium:triggers/font_dialog/item_warning {text:"That line is empty! Type some text before applying a style or font."}
execute in pandamium:staff_world if score @s item_font.field matches 3 unless data block 5 0 0 item.components."minecraft:lore"[2] run return run function pandamium:triggers/font_dialog/item_warning {text:"That line is empty! Type some text before applying a style or font."}
execute in pandamium:staff_world if score @s item_font.field matches 4 unless data block 5 0 0 item.components."minecraft:lore"[3] run return run function pandamium:triggers/font_dialog/item_warning {text:"That line is empty! Type some text before applying a style or font."}
# Only pad lore lines up to (and including) the selected line; never add empty lines after it.
execute in pandamium:staff_world unless data block 5 0 0 item.components."minecraft:lore"[0] run data modify block 5 0 0 item.components."minecraft:lore" set value [{text:""}]
execute in pandamium:staff_world if score @s item_font.field matches 2..4 unless data block 5 0 0 item.components."minecraft:lore"[1] run data modify block 5 0 0 item.components."minecraft:lore" append value {text:""}
execute in pandamium:staff_world if score @s item_font.field matches 3..4 unless data block 5 0 0 item.components."minecraft:lore"[2] run data modify block 5 0 0 item.components."minecraft:lore" append value {text:""}
execute in pandamium:staff_world if score @s item_font.field matches 4 unless data block 5 0 0 item.components."minecraft:lore"[3] run data modify block 5 0 0 item.components."minecraft:lore" append value {text:""}
# Read the selected line, apply the style to it directly, then write it back (same model as the item name and sign lines).
execute in pandamium:staff_world if score @s item_font.field matches 1 run data modify storage pandamium:temp text set from block 5 0 0 item.components."minecraft:lore"[0]
execute in pandamium:staff_world if score @s item_font.field matches 2 run data modify storage pandamium:temp text set from block 5 0 0 item.components."minecraft:lore"[1]
execute in pandamium:staff_world if score @s item_font.field matches 3 run data modify storage pandamium:temp text set from block 5 0 0 item.components."minecraft:lore"[2]
execute in pandamium:staff_world if score @s item_font.field matches 4 run data modify storage pandamium:temp text set from block 5 0 0 item.components."minecraft:lore"[3]
scoreboard players set <style> variable -1000
scoreboard players operation <style> variable -= @s item_font
scoreboard players set <returned> variable 0
function pandamium:impl/font/apply_style/main
execute if score <returned> variable matches 1 run return 0
execute unless score <valid_option> variable matches 1 run return run function pandamium:triggers/font_dialog/item_warning {text:"That is not a valid option!"}
# Write the styled line back to the selected lore entry.
scoreboard players set <data_changed> variable 0
execute in pandamium:staff_world if score @s item_font.field matches 1 store success score <data_changed> variable run data modify block 5 0 0 item.components."minecraft:lore"[0] set from storage pandamium:temp text
execute in pandamium:staff_world if score @s item_font.field matches 2 store success score <data_changed> variable run data modify block 5 0 0 item.components."minecraft:lore"[1] set from storage pandamium:temp text
execute in pandamium:staff_world if score @s item_font.field matches 3 store success score <data_changed> variable run data modify block 5 0 0 item.components."minecraft:lore"[2] set from storage pandamium:temp text
execute in pandamium:staff_world if score @s item_font.field matches 4 store success score <data_changed> variable run data modify block 5 0 0 item.components."minecraft:lore"[3] set from storage pandamium:temp text
# Nothing changed: stay silent (no notice dialog).
execute if score <data_changed> variable matches 0 run return 0
execute if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run scoreboard players set @s font.dialog_grad_pick 0
execute if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run scoreboard players reset @s font.gradient.left_colour
execute if score <mainhand> variable matches 1 in pandamium:staff_world run item replace entity @s weapon.mainhand from block 5 0 0 contents
execute if score <mainhand> variable matches 0 in pandamium:staff_world run item replace entity @s weapon.offhand from block 5 0 0 contents
# Success feedback: the dialog rebuild below is the in-dialog confirmation (no chat text).
execute if score @s font.dialog_active matches 1 run function pandamium:triggers/item_font/dialog/build
