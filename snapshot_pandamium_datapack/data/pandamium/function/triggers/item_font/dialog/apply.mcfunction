$data modify storage pandamium:temp font_dialog.typed set value {text:"$(text)"}
# Refuse an empty textbox for item names/lore: warn via a notice dialog instead of applying a blank.
execute if data storage pandamium:temp font_dialog.typed{text:""} run return run function pandamium:triggers/font_dialog/item_warning {text:"Enter some text! The name or lore line cannot be empty."}
# Re-read the base text from THIS player's held item (per-player) so another player's
# dialog build can't bleed into this edit.
function pandamium:triggers/item_font/dialog/read_preview
data modify storage pandamium:temp font_dialog.keep set from storage pandamium:temp item_font.preview_text
# Never merge placeholder/no-item text into the result: fall back to a plain component.
execute if data storage pandamium:temp font_dialog.keep{text:"(this item has no custom name)"} run data remove storage pandamium:temp font_dialog.keep
execute if data storage pandamium:temp font_dialog.keep{text:"(this line is empty)"} run data remove storage pandamium:temp font_dialog.keep
execute if data storage pandamium:temp font_dialog.keep{text:"You are not holding an item"} run data remove storage pandamium:temp font_dialog.keep
execute unless data storage pandamium:temp font_dialog.keep run data modify storage pandamium:temp font_dialog.keep set value {}
function pandamium:triggers/font_dialog/merge_typed_text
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
execute if score @s item_font.field matches 0 in pandamium:staff_world run data modify block 5 0 0 item.components."minecraft:custom_name" set from storage pandamium:temp font_dialog.text
# Only pad lore lines up to (and including) the selected line; never add empty lines after it.
execute if score @s item_font.field matches 1..4 in pandamium:staff_world unless data block 5 0 0 item.components."minecraft:lore"[0] run data modify block 5 0 0 item.components."minecraft:lore" set value [{text:""}]
execute if score @s item_font.field matches 2..4 in pandamium:staff_world unless data block 5 0 0 item.components."minecraft:lore"[1] run data modify block 5 0 0 item.components."minecraft:lore" append value {text:""}
execute if score @s item_font.field matches 3..4 in pandamium:staff_world unless data block 5 0 0 item.components."minecraft:lore"[2] run data modify block 5 0 0 item.components."minecraft:lore" append value {text:""}
execute if score @s item_font.field matches 4 in pandamium:staff_world unless data block 5 0 0 item.components."minecraft:lore"[3] run data modify block 5 0 0 item.components."minecraft:lore" append value {text:""}
execute if score @s item_font.field matches 1 in pandamium:staff_world run data modify block 5 0 0 item.components."minecraft:lore"[0] set from storage pandamium:temp font_dialog.text
execute if score @s item_font.field matches 2 in pandamium:staff_world run data modify block 5 0 0 item.components."minecraft:lore"[1] set from storage pandamium:temp font_dialog.text
execute if score @s item_font.field matches 3 in pandamium:staff_world run data modify block 5 0 0 item.components."minecraft:lore"[2] set from storage pandamium:temp font_dialog.text
execute if score @s item_font.field matches 4 in pandamium:staff_world run data modify block 5 0 0 item.components."minecraft:lore"[3] set from storage pandamium:temp font_dialog.text
execute if score <font_dialog.mainhand> variable matches 1 in pandamium:staff_world run item replace entity @s weapon.mainhand from block 5 0 0 contents
execute if score <font_dialog.mainhand> variable matches 0 in pandamium:staff_world run item replace entity @s weapon.offhand from block 5 0 0 contents
# Success feedback: the dialog rebuild below is the in-dialog confirmation (no chat text).
function pandamium:triggers/item_font/dialog/build
