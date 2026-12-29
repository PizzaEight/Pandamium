# Removes the selected sign line: same checks as apply, then writes an empty line through the normal
# apply raycast so the change feedback (sound/particles) and the dialog rebuild behave exactly like
# Apply. Clearing an already-empty line reports no change, so no feedback plays.
execute unless predicate pandamium:player/min_gameplay_perms/supporter run return run function pandamium:triggers/font_dialog/supporter_notice {title:"Sign Font",desc:"This command would let you change the colours and fonts of lines of text on signs!"}
execute if entity @s[gamemode=spectator] run return run function pandamium:triggers/font_dialog/sign_warning {text:"You cannot use this trigger in spectator mode!"}
execute if predicate pandamium:in_spawn unless predicate pandamium:player/min_staff_perms/moderator run return run function pandamium:triggers/font_dialog/sign_warning {text:"You cannot edit signs at spawn!"}
data modify storage pandamium:temp sign_dialog.text set value ""
tag @s add source
execute anchored eyes positioned ^ ^ ^ summon snowball run function pandamium:triggers/sign_font/dialog/apply_raycast
tag @s remove source