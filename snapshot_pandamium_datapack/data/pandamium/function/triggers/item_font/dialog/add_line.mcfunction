# Arguments: text. Appends the typed text as a new line group on the selected item line (50 character budget).
$data modify storage pandamium:temp font_add.text set value {text:"$(text)"}
execute if data storage pandamium:temp font_add.text{text:""} run return run function pandamium:triggers/font_dialog/item_warning {text:"Enter some text to add!"}
execute unless predicate pandamium:player/min_gameplay_perms/supporter run return run function pandamium:triggers/font_dialog/supporter_notice {title:"Item Font",desc:"This command would let you change the colours and fonts of your items!"}
execute if score @s jailed matches 1.. run return run function pandamium:triggers/font_dialog/item_warning {text:"You cannot use this trigger in jail!"}
execute if entity @s[gamemode=spectator] run return run function pandamium:triggers/font_dialog/item_warning {text:"You cannot use this trigger in spectator mode!"}
execute unless items entity @s weapon.* * run return run function pandamium:triggers/font_dialog/item_warning {text:"You are not holding an item!"}
execute store success score <font_dialog.mainhand> variable if items entity @s weapon.mainhand *
execute if score <font_dialog.mainhand> variable matches 1 in pandamium:staff_world run item replace block 5 0 0 contents from entity @s weapon.mainhand
execute if score <font_dialog.mainhand> variable matches 0 in pandamium:staff_world run item replace block 5 0 0 contents from entity @s weapon.offhand
execute in pandamium:staff_world run item modify block 5 0 0 contents pandamium:extend_custom_item
execute in pandamium:staff_world if items block 5 0 0 contents *[custom_data~{pandamium:{font:{cannot_modify:{all:1b}}}}] run return run function pandamium:triggers/font_dialog/item_warning {text:"You may not modify this item!"}
execute if score @s item_font.field matches 0 in pandamium:staff_world if items block 5 0 0 contents *[custom_data~{pandamium:{font:{cannot_modify:{name:1b}}}}] run return run function pandamium:triggers/font_dialog/item_warning {text:"You may not modify the name of this item!"}
execute if score @s item_font.field matches 1..4 in pandamium:staff_world if items block 5 0 0 contents *[custom_data~{pandamium:{font:{cannot_modify:{lore:1b}}}}] run return run function pandamium:triggers/font_dialog/item_warning {text:"You may not modify this item's lore!"}
execute in pandamium:staff_world if data block 5 0 0 item.components.minecraft:custom_data.pandamium.stored_mob run return run function pandamium:triggers/font_dialog/item_warning {text:"You may not modify this item!"}
# Guidebook items (any written book) cannot be edited at all (same as the chat menu).
function pandamium:triggers/font_dialog/is_guidebook
execute if score <is_guidebook> variable matches 1 run return run function pandamium:triggers/font_dialog/item_warning {text:"You may not modify this item!"}
# Only pad lore lines up to (and including) the selected line; never add empty lines after it.
execute if score @s item_font.field matches 1..4 in pandamium:staff_world unless data block 5 0 0 item.components."minecraft:lore"[0] run data modify block 5 0 0 item.components."minecraft:lore" set value [{text:""}]
execute if score @s item_font.field matches 2..4 in pandamium:staff_world unless data block 5 0 0 item.components."minecraft:lore"[1] run data modify block 5 0 0 item.components."minecraft:lore" append value {text:""}
execute if score @s item_font.field matches 3..4 in pandamium:staff_world unless data block 5 0 0 item.components."minecraft:lore"[2] run data modify block 5 0 0 item.components."minecraft:lore" append value {text:""}
execute if score @s item_font.field matches 4 in pandamium:staff_world unless data block 5 0 0 item.components."minecraft:lore"[3] run data modify block 5 0 0 item.components."minecraft:lore" append value {text:""}
# Read the selected line
data remove storage pandamium:temp font_line
execute if score @s item_font.field matches 0 in pandamium:staff_world run data modify storage pandamium:temp font_line set from block 5 0 0 item.components."minecraft:custom_name"
execute if score @s item_font.field matches 1 in pandamium:staff_world run data modify storage pandamium:temp font_line set from block 5 0 0 item.components."minecraft:lore"[0]
execute if score @s item_font.field matches 2 in pandamium:staff_world run data modify storage pandamium:temp font_line set from block 5 0 0 item.components."minecraft:lore"[1]
execute if score @s item_font.field matches 3 in pandamium:staff_world run data modify storage pandamium:temp font_line set from block 5 0 0 item.components."minecraft:lore"[2]
execute if score @s item_font.field matches 4 in pandamium:staff_world run data modify storage pandamium:temp font_line set from block 5 0 0 item.components."minecraft:lore"[3]
# Budget check (50 characters total)
function pandamium:impl/font/segment/sum {ns:"pandamium:temp",path:"font_line"}
data modify storage pandamium:temp font_segment.str set from storage pandamium:temp font_add.text.text
function pandamium:impl/font/segment/str_len
execute if score <segment.len> variable matches ..-1 run scoreboard players set <segment.len> variable 0
scoreboard players operation <segment.used> variable += <segment.len> variable
scoreboard players set <segment.budget> variable 50
scoreboard players operation <segment.budget> variable -= <segment.used> variable
execute if score <segment.budget> variable matches ..0 run return run function pandamium:triggers/font_dialog/item_warning {text:"That line is full (50/50 characters). Remove the last line to free up space before writing again."}
# Append the new line group and write back as a single vanilla TextComponent (export flattens ["", [line], ...] so custom_name/lore never store nested lists)
function pandamium:impl/font/segment/ensure {ns:"pandamium:temp",path:"font_line"}
data modify storage pandamium:temp font_line append value [{}]
data modify storage pandamium:temp font_line[-1][0] set from storage pandamium:temp font_add.text
function pandamium:impl/font/segment/normalize {ns:"pandamium:temp",path:"font_line"}
function pandamium:impl/font/segment/export {ns:"pandamium:temp",path:"font_line"}
execute if score @s item_font.field matches 0 in pandamium:staff_world run data modify block 5 0 0 item.components."minecraft:custom_name" set from storage pandamium:temp font_export
execute if score @s item_font.field matches 1 in pandamium:staff_world run data modify block 5 0 0 item.components."minecraft:lore"[0] set from storage pandamium:temp font_export
execute if score @s item_font.field matches 2 in pandamium:staff_world run data modify block 5 0 0 item.components."minecraft:lore"[1] set from storage pandamium:temp font_export
execute if score @s item_font.field matches 3 in pandamium:staff_world run data modify block 5 0 0 item.components."minecraft:lore"[2] set from storage pandamium:temp font_export
execute if score @s item_font.field matches 4 in pandamium:staff_world run data modify block 5 0 0 item.components."minecraft:lore"[3] set from storage pandamium:temp font_export
execute if score <font_dialog.mainhand> variable matches 1 in pandamium:staff_world run item replace entity @s weapon.mainhand from block 5 0 0 contents
execute if score <font_dialog.mainhand> variable matches 0 in pandamium:staff_world run item replace entity @s weapon.offhand from block 5 0 0 contents
# Success feedback: the dialog rebuild below is the in-dialog confirmation (no chat text).
function pandamium:triggers/item_font/dialog/build