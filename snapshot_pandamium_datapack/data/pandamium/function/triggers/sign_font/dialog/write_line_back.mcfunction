# Writes sign_font.preview_text back to the targeted sign's selected line, then rebuilds the dialog.
# All Lines mode: colour picks flow through here with the shared text; refuse them when the lines of
# this side differ (the shared text only exists when every line is identical).
execute if score @s sign_font.field matches 5 run function pandamium:triggers/sign_font/dialog/check_all_same
execute if score @s sign_font.field matches 5 unless score <sign_font.all_same> variable matches 1 if score @s font.dialog_active matches 1 run return run function pandamium:triggers/font_dialog/sign_warning {text:"The lines of this side are not identical! Select a single line to edit its colour."}
data modify storage pandamium:temp sign_dialog.text set from storage pandamium:temp sign_font.preview_text
tag @s add source
execute anchored eyes positioned ^ ^ ^ summon snowball run function pandamium:triggers/sign_font/dialog/apply_raycast
tag @s remove source
