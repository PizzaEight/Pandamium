#> Home name editor: builds the Name Home dialog (segment model like Name Warp).
# Expects pandamium:temp namehome_entry = the selected home entry (with .name list).
# Home index in @s namehome.target. Data shape mirrors warp: name: ["", [{text:...}], ...].
# No $ lines here: "$(name)" in the Add Line template stays literal for the dialog.

# Budget: 32 total chars like warp. max_length shrinks as segments are added.
# Base dialog skeleton (body[0] is the hint line, replaced by the "full" message at cap)
data modify storage pandamium:local functions."pandamium:triggers/namehome/*".dialog set value {type:"minecraft:multi_action",title:"Name Home",external_title:"Name Home",can_close_with_escape:1b,body:[{type:"minecraft:plain_message",contents:[{text:"Add text to build the name. Styles and colors apply to its last segment.\n(Text cannot be more than 32 characters total or contain \" or \\)",color:"gold"}],width:400}],inputs:[{type:"minecraft:text",key:"name",label:"Text Segment",width:350,max_length:32}],pause:false,after_action:"none",exit_action:{label:{translate:"gui.done"}},columns:2,actions:[]}
data modify storage pandamium:local functions."pandamium:triggers/namehome/*".dialog.body[0] set value {type:"minecraft:plain_message",width:400,contents:[{text:"",color:"green",extra:[{text:"ℹ",color:"blue"}," ",{text:"Hover here",color:"aqua"}," to learn how to use ",{text:"Name Home",color:"aqua"}],hover_event:{action:"show_text",value:[{text:"How to use Home:",color:"aqua"},{text:"\n",color:"green",extra:[{text:"1. ",color:"gray"},"Type in the textbox and click ",{text:"[Add Text Segment]",color:"white"}," to append a segment to the home name. You can add multiple segments to the same row this way.",{text:"\n2. ",color:"gray"},"Use the style buttons to style the last segment. ",{text:"[Clear]",color:"red"}," removes styles.",{text:"\n3. ",color:"gray"},"Use the color swatches and color mode buttons to color the last segment. With ",{text:"[Gradient]",color:"white"},", click two swatches for the start and end colors and it fades between them.",{text:"\n4. ",color:"gray"},"Styles and colors apply to the last segment of the home name. Use ",{text:"[Remove Last Line]",color:"red"}," to delete the last segment.",{text:"\nThe home name is limited to 32 characters total.",color:"red"},{text:"\nYou cannot use double quotes and backslashes in the text.",color:"red"}]}]}}],color:"aqua"}
function pandamium:triggers/namehome/edit/sum_name
scoreboard players set <home.remaining> variable 32
scoreboard players operation <home.remaining> variable -= <home.used> variable
execute if score <home.remaining> variable matches ..0 run scoreboard players set <home.remaining> variable 0
execute if score <home.remaining> variable matches 1.. run execute store result storage pandamium:local functions."pandamium:triggers/namehome/*".dialog.inputs[0].max_length int 1 run scoreboard players get <home.remaining> variable
execute if data storage pandamium:temp namehome_entry.name[1] if score <home.remaining> variable matches 2.. run data modify storage pandamium:local functions."pandamium:triggers/namehome/*".dialog.inputs[0].initial set value " "
# At cap (max_length 0 is invalid): hide the textbox and explain why in red at the top
execute if score <home.remaining> variable matches 0 run data remove storage pandamium:local functions."pandamium:triggers/namehome/*".dialog.inputs
execute if score <home.remaining> variable matches 0 run data modify storage pandamium:local functions."pandamium:triggers/namehome/*".dialog.body[0].contents set value [{text:"Name is full (32/32 characters).\n Remove the last line to free up space before writing again.",color:"red"}]
# Live preview of the current name (or placeholder)
execute if data storage pandamium:temp namehome_entry.name[1] run data modify storage pandamium:local functions."pandamium:triggers/namehome/*".dialog.body append value {type:"minecraft:plain_message",contents:[""],width:400}
execute if data storage pandamium:temp namehome_entry.name[1] run data modify storage pandamium:local functions."pandamium:triggers/namehome/*".dialog.body[1].contents append from storage pandamium:temp namehome_entry.name[][]
execute unless data storage pandamium:temp namehome_entry.name[1] run data modify storage pandamium:local functions."pandamium:triggers/namehome/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"No Name",color:"gray",italic:true}],width:400}
# Style pickers (same rows as warp, routed via trigger namehome)
data modify storage pandamium:local functions."pandamium:triggers/namehome/*".dialog.body append value {type:"minecraft:plain_message",width:400,contents:[{text:"Select Styles",color:"gray"}]}
function pandamium:triggers/namehome/edit/append_style_row
execute if score @s namehome.color_mode matches 0 run data modify storage pandamium:local functions."pandamium:triggers/namehome/*".dialog.body append value {type:"minecraft:plain_message",width:400,contents:[{text:"Select Color",color:"gray"}]}
execute if score @s namehome.color_mode matches 1 run data modify storage pandamium:local functions."pandamium:triggers/namehome/*".dialog.body append value {type:"minecraft:plain_message",width:400,contents:[{text:"Select 2 Colors",color:"gray"}]}
function pandamium:triggers/namehome/edit/append_colors_light
function pandamium:triggers/namehome/edit/append_colors_normal
function pandamium:triggers/namehome/edit/append_colors_dark
function pandamium:triggers/namehome/edit/append_color_mode_row
# Dialog buttons: Add Text Segment (hidden at cap) + Remove Last Line (with confirm)
execute if score <home.remaining> variable matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/namehome/*".dialog.actions append value {label:"Add Text Segment",tooltip:"Add the typed text segment to the home name",action:{type:"minecraft:dynamic/custom",id:"pandamium:run_function",additions:{command:"pandamium:triggers/namehome/edit/add"}}}
data modify storage pandamium:local functions."pandamium:triggers/namehome/*".dialog.actions append value {label:{color:red,text:"Remove Last Line"},tooltip:"Remove the last text segment",action:{type:"minecraft:show_dialog",dialog:{type:"minecraft:confirmation",title:"Remove Last Line",body:{type:"minecraft:plain_message",contents:"Are you sure you want to remove the last text segment from the home name?",width:400},after_action:"wait_for_response",yes:{label:{translate:"gui.yes"},tooltip:"Yes, remove the last text segment",action:{type:"minecraft:run_command",command:"trigger namehome set -7"}},no:{label:{translate:"gui.no"},tooltip:"No, go back",action:{type:"minecraft:run_command",command:"trigger namehome set -3"}}}}}
# Done returns to the Editing Home dialog (homes code -214 preserves homes.dialog_origin
# so that dialog's Done still returns to the invoking menu; like warp's Done -> My Warp)
data modify storage pandamium:local functions."pandamium:triggers/namehome/*".dialog.exit_action.action set value {type:"minecraft:run_command",command:"trigger homes set -214"}
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/namehome/*"
