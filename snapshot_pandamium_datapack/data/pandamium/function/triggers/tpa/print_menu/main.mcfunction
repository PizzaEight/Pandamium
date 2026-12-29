data modify storage pandamium:local functions."pandamium:triggers/tpa/*".dialog set value {\
	"type": "minecraft:multi_action",\
	"title": "Teleport to Friends",\
	"body": [\
		{\
			"type": "minecraft:plain_message",\
			"contents": "Choose a name from the list below to send that player a TPA request.\n\nThey will then be notified in chat and must accept the request.",\
			"width": 400\
		}\
	],\
	"exit_action": {\
		"label": "Close",\
		"action": {\
			"type": "minecraft:run_command",\
			"command": "trigger tpa set -201"\
		}\
	},\
	"columns": 1,\
	"pause": false,\
	"after_action": "none",\
	"actions": []\
}
#
# Dynamic exit (mirrors triggers/options/dialog/main_menu): Done returns to the
# menu recorded in tpa.dialog_origin (1..10, set by the -105..-114 entry codes
# in logic). Keep the route until this root is exited; the refresh click returns
# via the -213 preserve code. When no players are available this dialog becomes
# a notice below and copies exit_action into action, so stamp before that.
execute if score @s tpa.dialog_origin matches 1 run data modify storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger tpa set -202"}}
execute if score @s tpa.dialog_origin matches 2 run data modify storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger tpa set -203"}}
execute if score @s tpa.dialog_origin matches 3 run data modify storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger tpa set -204"}}
execute if score @s tpa.dialog_origin matches 4 run data modify storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger tpa set -205"}}
execute if score @s tpa.dialog_origin matches 5 run data modify storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger tpa set -206"}}
execute if score @s tpa.dialog_origin matches 6 run data modify storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger tpa set -207"}}
execute if score @s tpa.dialog_origin matches 7 run data modify storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger tpa set -208"}}
execute if score @s tpa.dialog_origin matches 8 run data modify storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger tpa set -209"}}
execute if score @s tpa.dialog_origin matches 9 run data modify storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger tpa set -210"}}
execute if score @s tpa.dialog_origin matches 10 run data modify storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger tpa set -211"}}
execute if score @s tpa_request.sender_id matches 1.. run scoreboard players operation <sender_id> variable = @s tpa_request.sender_id
execute if score @s tpa_request.sender_id matches 1.. as @a if score @s id = <sender_id> variable run function pandamium:triggers/tpa/print_menu/append_incoming_request
scoreboard players operation <sender_id> variable = @s id
execute as @a if score @s tpa_request.sender_id = <sender_id> variable run function pandamium:triggers/tpa/print_menu/append_outgoing_request
# List
data modify storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.body append value {type:"minecraft:plain_message",contents:["\n",{bold:true,text:"Player List:",underlined:true}," ",{shadow_color:0,text:"[🗘]",hover_event:{action:"show_text",value:"Click to refresh the player list"},click_event:{action:"run_command",command:"trigger tpa set -213"}}]}
data modify storage pandamium:local functions."pandamium:triggers/tpa/*".failed_actions set value []
execute store result score <source_is_guest> variable unless predicate pandamium:player/min_gameplay_perms/player
scoreboard players operation <source_id> variable = @s id
execute as @a run function pandamium:triggers/tpa/print_menu/as_player
data modify storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.actions append from storage pandamium:local functions."pandamium:triggers/tpa/*".failed_actions[]
execute unless data storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.actions[0] run data modify storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.type set value "minecraft:notice"
execute unless data storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.actions[0] run data modify storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.action set from storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.exit_action
execute unless data storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.actions[0] run data modify storage pandamium:local functions."pandamium:triggers/tpa/*".dialog.body append value {\
	"type": "minecraft:plain_message",\
	"contents": {"color":"red","text":"Looks like there is no one available to teleport to :("},\
	"width": 400\
}
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/tpa/*"
