# Removes the selected line from the held item: the custom name (Item Name) or the selected lore
# line. Removing a lore line also drops any trailing empty lines left behind (lines with no visible
# text after the last non-empty line), so an interior spacer line that had a different lore line
# after it is kept, while empties that ended up at the end go away with the removed text.
execute unless predicate pandamium:player/min_gameplay_perms/supporter run return run function pandamium:triggers/font_dialog/supporter_notice {title:"Item Font",desc:"This command would let you change the colours and fonts of your items!"}
execute if score @s jailed matches 1.. run return run function pandamium:triggers/font_dialog/item_warning {text:"You cannot use this trigger in jail!"}
execute if entity @s[gamemode=spectator] run return run function pandamium:triggers/font_dialog/item_warning {text:"You cannot use this trigger in spectator mode!"}
execute unless items entity @s weapon.* * run return run function pandamium:triggers/font_dialog/item_warning {text:"You are not holding an item!"}
execute store success score <font_dialog.mainhand> variable if items entity @s weapon.mainhand *
execute if score <font_dialog.mainhand> variable matches 1 in pandamium:staff_world run item replace block 5 0 0 contents from entity @s weapon.mainhand
execute if score <font_dialog.mainhand> variable matches 0 in pandamium:staff_world run item replace block 5 0 0 contents from entity @s weapon.offhand
execute in pandamium:staff_world if items block 5 0 0 contents *[custom_data~{pandamium:{font:{cannot_modify:{all:1b}}}}] run return run function pandamium:triggers/font_dialog/item_warning {text:"You may not modify this item!"}
execute if score @s item_font.field matches 0 in pandamium:staff_world if items block 5 0 0 contents *[custom_data~{pandamium:{font:{cannot_modify:{name:1b}}}}] run return run function pandamium:triggers/font_dialog/item_warning {text:"You may not modify this item's name!"}
execute if score @s item_font.field matches 1..4 in pandamium:staff_world if items block 5 0 0 contents *[custom_data~{pandamium:{font:{cannot_modify:{lore:1b}}}}] run return run function pandamium:triggers/font_dialog/item_warning {text:"You may not modify this item's lore!"}
execute in pandamium:staff_world if data block 5 0 0 item.components.minecraft:custom_data.pandamium.stored_mob run return run function pandamium:triggers/font_dialog/item_warning {text:"You may not modify this item!"}
# Guidebook items (any written book) cannot be edited at all (same as the chat menu).
function pandamium:triggers/font_dialog/is_guidebook
execute if score <is_guidebook> variable matches 1 run return run function pandamium:triggers/font_dialog/item_warning {text:"You may not modify this item!"}
# Item Name: drop the component entirely.
execute if score @s item_font.field matches 0 in pandamium:staff_world run data remove block 5 0 0 item.components."minecraft:custom_name"
# Lore line: remove the selected entry (later entries shift down into its place).
execute if score @s item_font.field matches 1 in pandamium:staff_world run data remove block 5 0 0 item.components."minecraft:lore"[0]
execute if score @s item_font.field matches 2 in pandamium:staff_world run data remove block 5 0 0 item.components."minecraft:lore"[1]
execute if score @s item_font.field matches 3 in pandamium:staff_world run data remove block 5 0 0 item.components."minecraft:lore"[2]
execute if score @s item_font.field matches 4 in pandamium:staff_world run data remove block 5 0 0 item.components."minecraft:lore"[3]
# Then trim up to four now-trailing empty lines (each pass removes the last entry while it has no
# visible text; empty entries still followed by a non-empty line are interior spacers and stay).
execute if score @s item_font.field matches 1..4 in pandamium:staff_world run function pandamium:triggers/item_font/dialog/trim_lore
execute if score @s item_font.field matches 1..4 in pandamium:staff_world run function pandamium:triggers/item_font/dialog/trim_lore
execute if score @s item_font.field matches 1..4 in pandamium:staff_world run function pandamium:triggers/item_font/dialog/trim_lore
execute if score @s item_font.field matches 1..4 in pandamium:staff_world run function pandamium:triggers/item_font/dialog/trim_lore
# An emptied lore list renders nothing; remove the leftover empty list.
execute if score @s item_font.field matches 1..4 in pandamium:staff_world if data block 5 0 0 item.components."minecraft:lore" unless data block 5 0 0 item.components."minecraft:lore"[0] run data remove block 5 0 0 item.components."minecraft:lore"
execute if score <font_dialog.mainhand> variable matches 1 in pandamium:staff_world run item replace entity @s weapon.mainhand from block 5 0 0 contents
execute if score <font_dialog.mainhand> variable matches 0 in pandamium:staff_world run item replace entity @s weapon.offhand from block 5 0 0 contents
# Success feedback: the dialog rebuild below is the in-dialog confirmation (no chat text).
function pandamium:triggers/item_font/dialog/build