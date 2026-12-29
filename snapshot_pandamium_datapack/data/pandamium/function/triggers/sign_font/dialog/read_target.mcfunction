# context: summoned snowball at the source player's eye position; reads the targeted sign's line texts.
# The side is resolved as the player (not the snowball), so it matches the side they are looking at.
function pandamium:utils/raycast/to_block
execute positioned as @s unless block ~ ~ ~ #all_signs run return run function pandamium:utils/kill_technical_entity_discretely
execute positioned as @s as @a[tag=source,limit=1] run function pandamium:triggers/sign_font/dialog/read_target/at_sign
function pandamium:utils/kill_technical_entity_discretely