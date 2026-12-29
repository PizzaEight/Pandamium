# Shows the Help hub dialog from its load-time template
# (startup/help/load_hub_template), stamping the exit per player like the
# Options root dialog: default Close, or Done back to the main menu list when
# entered from it (help.dialog_origin 1, set by the -2001 entry in logic).
data modify storage pandamium:help_hub hub.dialog.exit_action set value {label:"Close",action:{type:"minecraft:run_command",command:"trigger help set -1000"}}
execute if score @s help.dialog_origin matches 1 run data modify storage pandamium:help_hub hub.dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger help set -2002"}}
function pandamium:utils/show_dialog with storage pandamium:help_hub hub
