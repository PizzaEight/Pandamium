$data modify storage pandamium:temp font_dialog.typed set value {text:"$(text)"}
# Re-read the base text from the sign THIS player is looking at (per-player) so another
# player's dialog build can't bleed into this edit.
function pandamium:triggers/sign_font/dialog/read_preview
data modify storage pandamium:temp font_dialog.keep set from storage pandamium:temp sign_font.preview_text
# Never merge placeholder/no-sign text into the result: fall back to a plain component.
execute if data storage pandamium:temp font_dialog.keep{text:"(this line is empty)"} run data remove storage pandamium:temp font_dialog.keep
execute if data storage pandamium:temp font_dialog.keep{text:"You are not looking at a sign"} run data remove storage pandamium:temp font_dialog.keep
execute unless data storage pandamium:temp font_dialog.keep run data modify storage pandamium:temp font_dialog.keep set value {}
function pandamium:triggers/font_dialog/merge_typed_text
data modify storage pandamium:temp sign_dialog.text set from storage pandamium:temp font_dialog.text
execute unless predicate pandamium:player/min_gameplay_perms/supporter run return run function pandamium:triggers/font_dialog/supporter_notice {title:"Sign Font",desc:"This command would let you change the colours and fonts of lines of text on signs!"}
execute if entity @s[gamemode=spectator] run return run function pandamium:triggers/font_dialog/sign_warning {text:"You cannot use this trigger in spectator mode!"}
execute if predicate pandamium:in_spawn unless predicate pandamium:player/min_staff_perms/moderator run return run function pandamium:triggers/font_dialog/sign_warning {text:"You cannot edit signs at spawn!"}
tag @s add source
execute anchored eyes positioned ^ ^ ^ summon snowball run function pandamium:triggers/sign_font/dialog/apply_raycast
tag @s remove source
