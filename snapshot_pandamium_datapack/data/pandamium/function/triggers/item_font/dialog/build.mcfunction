
execute unless score @s item_font.field matches 0..4 run scoreboard players set @s item_font.field 0
execute unless score @s font.color_target matches 0..1 run scoreboard players set @s font.color_target 0

# Read the held item's current name/lore for the preview under the line selector.
function pandamium:triggers/item_font/dialog/read_preview

scoreboard players set @s font.dialog_active 1
scoreboard players set @s font.dialog_source 1

data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog set value {type:"minecraft:multi_action",title:"Item Font",external_title:"Item Font",body:[],inputs:[{type:"minecraft:text",key:"text",label:"Item Name",width:350,max_length:50}],pause:false,after_action:"none",exit_action:{label:"Close",action:{type:"minecraft:run_command",command:"trigger item_font set -71"}},columns:2,actions:[{label:"Add Text",tooltip:"Replace the selected item line with the typed text",action:{type:"minecraft:dynamic/custom",id:"pandamium:run_function",additions:{command:"pandamium:triggers/item_font/dialog/apply"}}},{label:{color:red,text:"Remove Text"},tooltip:"Remove the selected item line",action:{type:"minecraft:show_dialog",dialog:{type:"minecraft:confirmation",title:"Remove Text",body:{type:"minecraft:plain_message",contents:"Are you sure you want to remove the selected text from this item?",width:400},after_action:"wait_for_response",yes:{label:{translate:"gui.yes"},action:{type:"minecraft:dynamic/custom",id:"pandamium:run_function",additions:{command:"pandamium:triggers/item_font/dialog/remove_text"}}},no:{label:{translate:"gui.no"},action:{type:"minecraft:run_command",command:"trigger item_font set -73"}}}}}]}
execute if score @s item_font.dialog_origin matches 1 run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.exit_action set value {label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger item_font set -72"}}

execute if score @s item_font.field matches 0 run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.inputs[0].label set value "Item Name"
execute if score @s item_font.field matches 1 run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.inputs[0].label set value "Line 1"
execute if score @s item_font.field matches 2 run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.inputs[0].label set value "Line 2"
execute if score @s item_font.field matches 3 run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.inputs[0].label set value "Line 3"
execute if score @s item_font.field matches 4 run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.inputs[0].label set value "Line 4"

# Prefill the textbox with the current text plain string.
execute if score <preview_has> variable matches 1 run data modify storage do:io input set from storage pandamium:temp item_font.preview_text
execute if score <preview_has> variable matches 1 run function do:text/flatten
execute if score <preview_has> variable matches 1 if data storage do:io output run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.inputs[0].initial set from storage do:io output

# Styles, colors, and the textbox all operate on the selected line.
data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body append value {type:"minecraft:plain_message",width:400,contents:[{text:"",color:"green",hover_event:{action:"show_text",value:[{text:"",color:"green"},{text:"How to use Item Font:",color:"aqua"},{text:"\n1. ",color:"gray"},"Type in the textbox and click ",{text:"[Add Text]",color:"white"}," to replace the selected line's text while keeping its color, style, and font. The textbox is prefilled with the current line.",{text:"\n2. ",color:"gray"},"Use the style buttons to style the last segment of the selected line. ",{text:"[Clear]",color:"red"}," removes those styles.",{text:"\n3. ",color:"gray"},"Use the color swatches and color mode buttons to set the line's color. With ",{text:"[Gradient]",color:"white"},", click two swatches to choose the start and end colors and it fades between them.",{text:"\n4. ",color:"gray"},"Styles and colors apply to the last segment of the selected line only. The item name and each lore line (Line 1-4) are edited separately.",{text:"\n5. ",color:"gray"},"You can edit the selected line and add multiple text lines (Line 1-4) separately; ",{text:"[Add Text]",color:"white"}," replaces the selected line's text while keeping its formatting.",{text:"\nEach item name and each lore line allows up to 50 characters. You cannot use double quotes and backslashes in the text.",color:"red"}]},extra:[{text:"ℹ",color:"blue"}," ",{text:"Hover here",color:"aqua"}," to learn how to use ",{text:"Item Font",color:"aqua"}]}]}
function pandamium:triggers/font_dialog/append_styles {trigger_id:"item_font",section:1,label_color:"gray"}

# Highlight active styles in gold.
execute if data storage pandamium:temp item_font.preview_text{bold:1b} run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-2].contents[2] merge value {color:"gold",bold:true}
execute if score <preview_has> variable matches 1 unless data storage pandamium:temp item_font.preview_text{italic:0b} run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-2].contents[4] merge value {color:"gold",italic:true}
execute if data storage pandamium:temp item_font.preview_text{underlined:1b} run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-2].contents[6] merge value {color:"gold",underlined:true}
execute if data storage pandamium:temp item_font.preview_text{strikethrough:1b} run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-2].contents[8] merge value {color:"gold",strikethrough:true}
execute if data storage pandamium:temp item_font.preview_text{obfuscated:1b} run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-2].contents[9] merge value {color:"gold"}
execute if data storage pandamium:temp item_font.preview_text{obfuscated:1b} run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-2].contents[10] merge value {color:"gold",obfuscated:true}
execute if data storage pandamium:temp item_font.preview_text{obfuscated:1b} run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-2].contents[11] merge value {color:"gold"}

# Highlight the selected font in gold.
execute if data storage pandamium:temp item_font.preview_text{font:"minecraft:uniform"} run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-1].contents[3] merge value {color:"gold"}

# Galactic Alphabet.
execute if data storage pandamium:temp item_font.preview_text{font:"minecraft:alt"} run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-1].contents[4] merge value {color:"gold"}
execute if data storage pandamium:temp item_font.preview_text{font:"minecraft:alt"} run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-1].contents[5] merge value {color:"gold"}
execute if data storage pandamium:temp item_font.preview_text{font:"minecraft:alt"} run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-1].contents[6] merge value {color:"gold"}

# Illager Runes.
execute if data storage pandamium:temp item_font.preview_text{font:"minecraft:illageralt"} run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-1].contents[7] merge value {color:"gold"}
execute if data storage pandamium:temp item_font.preview_text{font:"minecraft:illageralt"} run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-1].contents[8] merge value {color:"gold"}
execute if data storage pandamium:temp item_font.preview_text{font:"minecraft:illageralt"} run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-1].contents[9] merge value {color:"gold"}

execute unless data storage pandamium:temp item_font.preview_text.font run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-1].contents[1] merge value {color:"gold"}

data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[0].contents insert 0 value ""
data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[0].contents append value "\n\n"
data remove storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[1].contents[0]
data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[0].contents append from storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[1].contents
data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[0].contents append value "\n\n"
data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[0].contents append from storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[2].contents
data remove storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[2]
data remove storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[1]
function pandamium:triggers/font_dialog/append_color_title {trigger_id:"item_font"}
function pandamium:triggers/font_dialog/append_palette {trigger_id:"item_font",section:1}
function pandamium:triggers/font_dialog/append_color_modes {trigger_id:"item_font",section:1}
function pandamium:triggers/font_dialog/append_color_target {trigger_id:"item_font"}
function pandamium:triggers/font_dialog/append_item_selector

data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body append value {type:"minecraft:plain_message",width:400,contents:["",{text:"Current Text: ",color:"gray"}]}

# Wrap bare-string item text so defaults can be applied to the preview.
scoreboard players set <preview_wrapped> variable 0
execute store success score <preview_wrapped> variable run data modify storage pandamium:temp item_font.preview_text.probe set value 0
execute if data storage pandamium:temp item_font.preview_text run data remove storage pandamium:temp item_font.preview_text.probe
data remove storage pandamium:temp item_font.preview_component
execute if score <preview_wrapped> variable matches 1 run data modify storage pandamium:temp item_font.preview_component set from storage pandamium:temp item_font.preview_text
execute if score <preview_wrapped> variable matches 0 run data modify storage pandamium:temp item_font.preview_component set value {text:"",extra:[]}
execute if score <preview_wrapped> variable matches 0 run data modify storage pandamium:temp item_font.preview_component.extra append from storage pandamium:temp item_font.preview_text

data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-1].contents append from storage pandamium:temp item_font.preview_component
data remove storage pandamium:temp item_font.preview_component

# Item text renders italic by default.
execute unless data storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-1].contents[-1].italic run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-1].contents[-1].italic set value true

# Item lore with no colour renders dark_purple by default.
execute if score @s item_font.field matches 1..4 unless data storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-1].contents[-1].color run data modify storage pandamium:local functions."pandamium:triggers/item_font/*".dialog.body[-1].contents[-1].color set value "dark_purple"

function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/item_font/*"
