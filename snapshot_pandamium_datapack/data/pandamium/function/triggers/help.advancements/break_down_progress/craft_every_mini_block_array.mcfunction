data modify storage pandamium:local functions."pandamium:triggers/help.advancements/*".dialog set value {\
  "type": "minecraft:notice",\
  "title": "Advancement Progress",\
  "body": [\
    {\
      "type": "minecraft:plain_message",\
      "contents": [\
        "You have crafted ",\
        {bold:true,text:"???"},\
        " out of ",\
        {bold:true,text:"???"},\
        [" mini blocks for ",{bold:true,text:"Minicraft: Pandamium Edition"},"!"]\
      ],\
      "width": 500\
    }\
  ],\
	"action": { \
		"label": "Done", \
		"action": { \
			"type": "minecraft:run_command", \
			"command": "trigger help.advancements set -82" \
		} \
	} \
}
execute if score <total_missing> variable matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/help.advancements/*".dialog.body[0].contents append value [{italic:true,text:"\nThe "},"???",{italic:true,text:" remaining mini blocks to craft are:"}]
execute store result storage pandamium:local functions."pandamium:triggers/help.advancements/*".dialog.body[0].contents[1].text int 1 run scoreboard players get <total_completed> variable
execute store result storage pandamium:local functions."pandamium:triggers/help.advancements/*".dialog.body[0].contents[3].text int 1 run scoreboard players get <goal> variable
execute store result storage pandamium:local functions."pandamium:triggers/help.advancements/*".dialog.body[0].contents[-1][1] int 1 run scoreboard players get <total_missing> variable
data modify storage pandamium:local functions."pandamium:triggers/help.advancements/*".dialog.body[0].contents[1].text set string storage pandamium:local functions."pandamium:triggers/help.advancements/*".dialog.body[0].contents[1].text
data modify storage pandamium:local functions."pandamium:triggers/help.advancements/*".dialog.body[0].contents[3].text set string storage pandamium:local functions."pandamium:triggers/help.advancements/*".dialog.body[0].contents[3].text
data modify storage pandamium:local functions."pandamium:triggers/help.advancements/*".dialog.body[0].contents[-1][1] set string storage pandamium:local functions."pandamium:triggers/help.advancements/*".dialog.body[0].contents[-1][1]
execute if score <total_missing> variable matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/help.advancements/*".dialog.body append value {type:"minecraft:plain_message",width:500,contents:["",{color:"aqua",underlined:true,text:"[List]",hover_event:{action:"show_text",value:"Show as list"},click_event:{action:"run_command",command:"trigger help.advancements set 101"}},"   ",{color:"gold",bold:true,text:"[Grid]",click_event:{action:"run_command",command:"trigger help.advancements set 201"}}]}
scoreboard players set <array_per_row> variable 16
scoreboard players set <array_i> variable 0
data modify storage pandamium:local functions."pandamium:triggers/help.advancements/main".array set value [""]
execute if data storage pandamium:local functions."pandamium:triggers/help.advancements/main".missing[0] run function pandamium:triggers/help.advancements/break_down_progress/array_loop
data modify storage pandamium:local functions."pandamium:triggers/help.advancements/*".dialog.body append value {type:"minecraft:plain_message",width:500,contents:[]}
data modify storage pandamium:local functions."pandamium:triggers/help.advancements/*".dialog.body[-1].contents append from storage pandamium:local functions."pandamium:triggers/help.advancements/main".array[]
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/help.advancements/*"
