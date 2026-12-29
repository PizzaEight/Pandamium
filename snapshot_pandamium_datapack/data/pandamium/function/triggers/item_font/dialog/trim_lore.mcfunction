# Removes the lore's last entry when it has no visible text. Called a few times by remove_text to
# drop now-trailing empty lines. The entry's flattened plain string is compared against "": a
# `data modify ... set from` that changes nothing stores success 0 (MC-136904), so both bare-string
# and styled empty-component entries are detected. Run in the staff_world dimension context.
scoreboard players set <trim_nonempty> variable 1
data remove storage pandamium:temp item_font.trim
data remove storage do:io output
execute if data block 5 0 0 item.components."minecraft:lore" run data modify storage pandamium:temp item_font.trim set from block 5 0 0 item.components."minecraft:lore"[-1]
execute if data storage pandamium:temp item_font.trim run data modify storage do:io input set from storage pandamium:temp item_font.trim
execute if data storage pandamium:temp item_font.trim run function do:text/flatten
execute if data storage do:io output run data modify storage pandamium:temp item_font.trim_probe set value ""
execute if data storage do:io output run execute store success score <trim_nonempty> variable run data modify storage pandamium:temp item_font.trim_probe set from storage do:io output
execute if score <trim_nonempty> variable matches 0 run data remove block 5 0 0 item.components."minecraft:lore"[-1]
data remove storage pandamium:temp item_font.trim
data remove storage pandamium:temp item_font.trim_probe