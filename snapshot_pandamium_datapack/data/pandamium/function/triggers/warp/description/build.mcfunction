# Builds the Description dialog with flair-style style/color pickers.
# Expects `warp_entry` in `pandamium:temp`.
# Budget: 50 total chars. max_length shrinks as segments are added; textbox prefills " " once a segment exists.
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog set value {type:"minecraft:multi_action",title:"Description",external_title:"Description",body:[{type:"minecraft:plain_message",contents:[{text:"Add text to build the description. Styles and colors apply to its last segment.\n(Text cannot be more than 50 characters total or contain \" or \\)",color:"gold"}],width:400}],inputs:[{type:"minecraft:text",key:"name",label:"Text Segment",width:350,max_length:50}],pause:false,after_action:"none",exit_action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger warp set 2"}},columns:2,actions:[]}
function pandamium:triggers/warp/length/sum_description
scoreboard players set <warp.remaining> variable 50
scoreboard players operation <warp.remaining> variable -= <warp.used> variable
execute if score <warp.remaining> variable matches ..0 run scoreboard players set <warp.remaining> variable 0
execute if score <warp.remaining> variable matches 1.. run execute store result storage pandamium:local functions."pandamium:triggers/warp/*".dialog.inputs[0].max_length int 1 run scoreboard players get <warp.remaining> variable
execute if data storage pandamium:temp warp_entry.description[1] if score <warp.remaining> variable matches 2.. run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.inputs[0].initial set value " "
# At cap (max_length 0 is invalid): hide the textbox and explain why in red at the top
execute if score <warp.remaining> variable matches 0 run data remove storage pandamium:local functions."pandamium:triggers/warp/*".dialog.inputs
execute if score <warp.remaining> variable matches 0 run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body[0].contents set value [{text:"Description is full (50/50 characters)\nRemove the last line to free up space before writing again.",color:"red"}]
execute if data storage pandamium:temp warp_entry.description[1] run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body append value {type:"minecraft:plain_message",contents:[""],width:400}
execute if data storage pandamium:temp warp_entry.description[1] run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body[1].contents append from storage pandamium:temp warp_entry.description[][]
execute unless data storage pandamium:temp warp_entry.description[1] run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"No Description",color:"gray",italic:true}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body append value {type:"minecraft:plain_message",width:400,contents:[{text:"Select Styles",color:"gray"}]}
function pandamium:triggers/warp/style/append_style_row {key:"description"}
execute if score @s warp.color_mode matches 0 run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body append value {type:"minecraft:plain_message",width:400,contents:[{text:"Select Color",color:"gray"}]}
execute if score @s warp.color_mode matches 1 run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.body append value {type:"minecraft:plain_message",width:400,contents:[{text:"Select 2 Colors",color:"gray"}]}
function pandamium:triggers/warp/style/append_colors_light
function pandamium:triggers/warp/style/append_colors_normal
function pandamium:triggers/warp/style/append_colors_dark
function pandamium:triggers/warp/style/append_color_mode_row
# real dialog buttons: Add Text Segment (hidden at cap) + Remove Last Line (with confirm)
execute if score <warp.remaining> variable matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions append value {label:"Add Text Segment",tooltip:"Add the typed text segment to the warp description",action:{type:"minecraft:dynamic/custom",id:"pandamium:run_function",additions:{command:"pandamium:triggers/warp/description/add"}}}
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions append value {label:{color:red,text:"Remove Last Line"},tooltip:"Remove the last text segment",action:{type:"minecraft:show_dialog",dialog:{type:"minecraft:confirmation",title:"Remove Last Line",body:{type:"minecraft:plain_message",contents:"Are you sure you want to remove the last text segment from the warp description?",width:400},after_action:"wait_for_response",yes:{label:{translate:"gui.yes"},tooltip:"Yes, remove the last text segment",action:{type:"minecraft:run_command",command:"trigger warp set -8"}},no:{label:{translate:"gui.no"},tooltip:"No, go back",action:{type:"minecraft:run_command",command:"trigger warp set -6"}}}}}
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/warp/*"
