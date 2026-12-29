# context: summoned snowball at the source player's eye position (from item_font entry). Sets
# <dialog.sign_found> to 1 when the player is looking at a sign, and plays the target particles there.
scoreboard players set <dialog.sign_found> variable 0
function pandamium:utils/raycast/to_block
# Only a real raycast hit can mark the target found; the wrapper leaves the snowball where it started on a miss.
execute if score <hit> variable matches 1 positioned as @s if block ~ ~ ~ #all_signs run scoreboard players set <dialog.sign_found> variable 1
execute if score <hit> variable matches 1 positioned as @s if block ~ ~ ~ #all_signs run particle minecraft:wax_off ~ ~0.25 ~ 0.25 0.25 0.25 0.5 5
function pandamium:utils/kill_technical_entity_discretely
