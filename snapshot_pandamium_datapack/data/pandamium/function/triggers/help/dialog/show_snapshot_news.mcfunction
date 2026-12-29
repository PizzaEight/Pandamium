# Shows the Snapshot News dialog from its load-time template
# (startup/snapshot_news/load_template), stamping the sole button per player
# like the Options root dialog: default Cancel (on-join shows and typed opens,
# snapshot_news.dialog_origin 0/unset), or Done back to the invoking menu list
# when entered from one (1=options, 2=help/all_menus, 10=guide/options, set by
# the -3001/-3002/-3010 entries in triggers/help/logic).
data modify storage pandamium:snapshot_news news.dialog.action set value {label:"Cancel",action:{type:"minecraft:run_command",command:"trigger help set -3100"}}
execute if score @s snapshot_news.dialog_origin matches 1 run data modify storage pandamium:snapshot_news news.dialog.action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help set -3101"}}
execute if score @s snapshot_news.dialog_origin matches 2 run data modify storage pandamium:snapshot_news news.dialog.action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help set -3102"}}
execute if score @s snapshot_news.dialog_origin matches 10 run data modify storage pandamium:snapshot_news news.dialog.action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help set -3110"}}
function pandamium:utils/show_dialog with storage pandamium:snapshot_news news
