# context: summoned snowball at the source player's eye position; appends the typed text to the targeted sign line.
function pandamium:utils/raycast/to_block
execute positioned as @s unless block ~ ~ ~ #all_signs run execute as @a[tag=source,limit=1] run function pandamium:triggers/font_dialog/sign_warning {text:"You are not looking at a sign!"}
execute positioned as @s unless block ~ ~ ~ #all_signs run return run function pandamium:utils/kill_technical_entity_discretely
execute positioned as @s as @a[tag=source,limit=1] run function pandamium:triggers/sign_font/dialog/add_raycast/at_sign
execute as @a[tag=source,limit=1] if score <segment.ok> variable matches 0 run function pandamium:triggers/font_dialog/sign_warning {text:"That line is full (15/15 characters). Remove the last line to free up space before writing again."}
# Success feedback: the dialog rebuild below is the in-dialog confirmation (no chat text).
execute as @a[tag=source,limit=1] run function pandamium:triggers/sign_font/dialog/build
function pandamium:utils/kill_technical_entity_discretely