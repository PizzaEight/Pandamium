# context: summoned snowball at the source player's eye position; writes the typed text to the targeted sign line.
# The side is resolved as the player (not the snowball), so it matches the side they are looking at.
function pandamium:utils/raycast/to_block
execute positioned as @s unless block ~ ~ ~ #all_signs run execute as @a[tag=source,limit=1] run function pandamium:triggers/font_dialog/sign_warning {text:"You are not looking at a sign!"}
execute positioned as @s unless block ~ ~ ~ #all_signs run return run function pandamium:utils/kill_technical_entity_discretely
execute positioned as @s as @a[tag=source,limit=1] run function pandamium:triggers/sign_font/dialog/apply_raycast/at_sign
# Success feedback (playsound + edit particles) plays inside at_sign when the typed text actually
# changed the line; the dialog rebuild below is the in-dialog confirmation.
execute as @a[tag=source,limit=1] run function pandamium:triggers/sign_font/dialog/build
function pandamium:utils/kill_technical_entity_discretely
