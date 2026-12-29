# Dialog colour-pick guard: blocks guidebook items (and items flagged with cannot_modify) before
# the colour/gradient write-back. Copies the held item to block 5 0 0 in pandamium:staff_world,
# runs the shared guidebook detection, and shows the warning dialog when the item must not be
# edited. Sets <font_guidebook_blocked> to 1 when blocked.
scoreboard players set <font_guidebook_blocked> variable 0
execute store success score <font_dialog.mainhand> variable if items entity @s weapon.mainhand *
execute if score <font_dialog.mainhand> variable matches 1 in pandamium:staff_world run item replace block 5 0 0 contents from entity @s weapon.mainhand
execute if score <font_dialog.mainhand> variable matches 0 in pandamium:staff_world run item replace block 5 0 0 contents from entity @s weapon.offhand
execute in pandamium:staff_world run item modify block 5 0 0 contents pandamium:extend_custom_item
execute in pandamium:staff_world if items block 5 0 0 contents *[custom_data~{pandamium:{font:{cannot_modify:{all:1b}}}}] run scoreboard players set <font_guidebook_blocked> variable 1
execute if score @s item_font.field matches 1..4 in pandamium:staff_world if items block 5 0 0 contents *[custom_data~{pandamium:{font:{cannot_modify:{lore:1b}}}}] run scoreboard players set <font_guidebook_blocked> variable 1
execute if score @s item_font.field matches 0 in pandamium:staff_world if items block 5 0 0 contents *[custom_data~{pandamium:{font:{cannot_modify:{name:1b}}}}] run scoreboard players set <font_guidebook_blocked> variable 1
function pandamium:triggers/font_dialog/is_guidebook
execute if score <is_guidebook> variable matches 1 run scoreboard players set <font_guidebook_blocked> variable 1
execute if score <font_guidebook_blocked> variable matches 1 run return run function pandamium:triggers/font_dialog/item_warning {text:"You may not modify this item!"}
