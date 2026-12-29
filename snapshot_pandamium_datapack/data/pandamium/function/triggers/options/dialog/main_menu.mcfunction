#> Opens the dialog-based main Options menu (replaces the old chat menu opener).
# Built at runtime because some entries are permission-gated or seasonal:
#   - Gameplay / Privacy / Accessibility: always available
#   - Halloween / Christmas: only offered during October / December (inserted below Gameplay)
#   - Staff / Server: helper+ only
#   - Alts: only for players with alt accounts
data modify storage pandamium:local functions."pandamium:triggers/options/*".dialog set value \
{ \
    type: "minecraft:multi_action", \
    title: "Pandamium Options", \
    external_title: "Options", \
    body: {type:"minecraft:plain_message",contents:"Select a category.",width:400}, \
    pause: false, \
    after_action: "none", \
    columns: 1, \
    actions: [ \
        { \
            label: "Gameplay...", \
            tooltip: {text:"Configure gameplay settings like keep inventory, phantom spawning, attack indicator, and more."}, \
            action: {type:"minecraft:run_command",command:"trigger options set -100001"} \
        }, \
        { \
            label: "Accessibility...", \
            tooltip: {text:"Configure accessibility settings like preferred pronouns, secondary pronouns, and dynamic triggers."}, \
            action: {type:"minecraft:run_command",command:"trigger options set -100002"} \
        }, \
         { \
            label: "Privacy...", \
            tooltip: {text:"Configure privacy settings like TPA requests, mail, hide coordinates, and leader board trophy."}, \
            action: {type:"minecraft:run_command",command:"trigger options set -100003"} \
        } \
    ], \
    "exit_action": {label:"Close",action:{type:"minecraft:run_command",command:"trigger options set -100013"}} \
}
# Construct the root exit action from the per-player entry route. Keep the route until this root is exited.
execute if score @s options.dialog_origin matches 1 run data modify storage pandamium:local functions."pandamium:triggers/options/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger options set -100012"}}
execute if score @s options.dialog_origin matches 2 run data modify storage pandamium:local functions."pandamium:triggers/options/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger options set -100023"}}
execute if score @s options.dialog_origin matches 3 run data modify storage pandamium:local functions."pandamium:triggers/options/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger options set -100024"}}
execute if score @s options.dialog_origin matches 4 run data modify storage pandamium:local functions."pandamium:triggers/options/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger options set -100025"}}
execute if score @s options.dialog_origin matches 5 run data modify storage pandamium:local functions."pandamium:triggers/options/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger options set -100026"}}
execute if score @s options.dialog_origin matches 6 run data modify storage pandamium:local functions."pandamium:triggers/options/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger options set -100027"}}
execute if score @s options.dialog_origin matches 7 run data modify storage pandamium:local functions."pandamium:triggers/options/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger options set -100028"}}
execute if score @s options.dialog_origin matches 8 run data modify storage pandamium:local functions."pandamium:triggers/options/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger options set -100029"}}
execute if score @s options.dialog_origin matches 9 run data modify storage pandamium:local functions."pandamium:triggers/options/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger options set -100030"}}
execute if score @s options.dialog_origin matches 10 run data modify storage pandamium:local functions."pandamium:triggers/options/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger options set -100031"}}
# Seasonal categories, inserted directly below "Gameplay..." and only offered while their event runs.
# October and December are mutually exclusive, so both always end up right below "Gameplay...".
execute if score <month> global matches 10 run data modify storage pandamium:local functions."pandamium:triggers/options/*".dialog.actions insert 1 value {label:{color:"white",text:"Halloween..."},tooltip:{text:"Configure Flying Eyeball Spawning \n(Only available in October)"},action:{type:"minecraft:run_command",command:"trigger options set -100008"}}
execute if score <month> global matches 12 run data modify storage pandamium:local functions."pandamium:triggers/options/*".dialog.actions insert 1 value {label:{color:"white",text:"Christmas..."},tooltip:{text:"Configure Christmas Mob Spawning \n(Only available in December)"},action:{type:"minecraft:run_command",command:"trigger options set -100009"}}
execute if predicate pandamium:player/min_staff_perms/helper run data modify storage pandamium:local functions."pandamium:triggers/options/*".dialog.actions append value {label:{color:"gold",text:"Staff..."},tooltip:{text:"Configure staff settings \n(staff only)."},action:{type:"minecraft:run_command",command:"trigger options set 4"}}
execute if predicate pandamium:player/min_staff_perms/helper run data modify storage pandamium:local functions."pandamium:triggers/options/*".dialog.actions append value {label:{color:"gold",text:"Server..."},tooltip:{text:"Configure server settings \n(staff only)."},action:{type:"minecraft:run_command",command:"trigger options set 5"}}
execute if predicate pandamium:player/min_staff_perms/helper if data storage pandamium.db.players:io selected.entry.data.alts[0] run data modify storage pandamium:local functions."pandamium:triggers/options/*".dialog.actions append value {label:{color:"gold",text:"Alts..."},tooltip:{text:"Manage your alternate accounts."},action:{type:"minecraft:run_command",command:"trigger options set 6"}}
function pandamium:triggers/options/dialog/show with storage pandamium:local functions."pandamium:triggers/options/*"
