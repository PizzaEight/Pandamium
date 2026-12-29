# Title-only mode keeps the same line-based editor and style/color toolbar.
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:multi_action",title:"Set Mail Title",external_title:"Set Mail Title",body:[{type:"minecraft:plain_message",contents:[{text:"Add text to build the title. Styles and colors apply to its last segment.\n(Text cannot be more than 50 characters total or contain \" or \\)",color:"gold"}],width:400}],pause:false,after_action:"none",exit_action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -22"}},columns:2,inputs:[{type:"minecraft:text",key:"title",label:"Text Segment",width:350,max_length:50}],actions:[{label:"Add Text Segment",tooltip:"Add the typed text segment to the mail title",action:{type:"minecraft:dynamic/custom",id:"pandamium:run_function",additions:{command:"pandamium:triggers/mail/dialog/message_editor_v2/add_title_line"}}}]}
function pandamium:triggers/mail/dialog/build_message_editor_v2/sum_title
scoreboard players set <mail_title_remaining> variable 50
scoreboard players operation <mail_title_remaining> variable -= <mail_title_used> variable
execute if score <mail_title_remaining> variable matches ..0 run scoreboard players set <mail_title_remaining> variable 0
execute if score <mail_title_remaining> variable matches 1.. run execute store result storage pandamium:local functions."pandamium:triggers/mail/*".dialog.inputs[0].max_length int 1 run scoreboard players get <mail_title_remaining> variable
execute if data storage pandamium.db.mail:io selected.entry.data.title.extra[0] if score <mail_title_remaining> variable matches 2.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.inputs[0].initial set value " "
execute unless data storage pandamium.db.mail:io selected.entry.data.title.extra[0] if data storage pandamium.db.mail:io selected.entry.data.title.text unless data storage pandamium.db.mail:io selected.entry.data.title{text:""} if score <mail_title_remaining> variable matches 2.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.inputs[0].initial set value " "
data remove storage pandamium:temp mail_editor_probe
execute if data storage pandamium.db.mail:io selected.entry.data.title run data modify storage pandamium:temp mail_editor_probe set from storage pandamium.db.mail:io selected.entry.data.title
execute store success score <mail_editor_is_str> variable run data modify storage pandamium:temp mail_editor_probe.probe set value 0
execute if data storage pandamium:temp mail_editor_probe if score <mail_editor_is_str> variable matches 0 unless data storage pandamium:temp {mail_editor_probe:""} if score <mail_title_remaining> variable matches 2.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.inputs[0].initial set value " "
execute if score <mail_title_remaining> variable matches 0 run data remove storage pandamium:local functions."pandamium:triggers/mail/*".dialog.inputs
execute if score <mail_title_remaining> variable matches 0 run data remove storage pandamium:local functions."pandamium:triggers/mail/*".dialog.actions
execute if score <mail_title_remaining> variable matches 0 run data remove storage pandamium:local functions."pandamium:triggers/mail/*".dialog.columns
execute if score <mail_title_remaining> variable matches 0 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.action set from storage pandamium:local functions."pandamium:triggers/mail/*".dialog.exit_action
execute if score <mail_title_remaining> variable matches 0 run data remove storage pandamium:local functions."pandamium:triggers/mail/*".dialog.exit_action
execute if score <mail_title_remaining> variable matches 0 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.type set value "minecraft:notice"
execute if score <mail_title_remaining> variable matches 0 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[0].contents set value [{text:"Title is full (50/50 characters).\nRemove the last segment to free up space before writing again.",color:"red"}]
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""}],width:400}
execute if data storage pandamium.db.mail:io selected.entry.data.title run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium.db.mail:io selected.entry.data.title
execute unless data storage pandamium.db.mail:io selected.entry.data.title run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"No Title",color:"gray",italic:true}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"Lines: ",color:"gray"},{text:"[Remove Last Segment]",color:"red",hover_event:{action:"show_text",value:"Remove the last segment of the title"},click_event:{action:"run_command",command:"trigger mail set -45"}},{text:"  "},{text:"[Clear Title]",color:"dark_red",hover_event:{action:"show_text",value:"Clear the entire title"},click_event:{action:"run_command",command:"trigger mail set -46"}}],width:400}
function pandamium:triggers/mail/dialog/build_message_editor_v2/prepare_target
function pandamium:triggers/font_dialog/append_styles {trigger_id:"mail",section:1}
data remove storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1]
data remove storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[11]
data remove storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[10]
data remove storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[9]
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents insert 9 value {text:" "}
execute if data storage pandamium:temp mail_editor_target{bold:1b} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[2] merge value {color:"gold",bold:true}
execute if data storage pandamium:temp mail_editor_target{italic:1b} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[4] merge value {color:"gold",italic:true}
execute if data storage pandamium:temp mail_editor_target{underlined:1b} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[6] merge value {color:"gold",underlined:true}
execute if data storage pandamium:temp mail_editor_target{strikethrough:1b} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[8] merge value {color:"gold",strikethrough:true}
function pandamium:triggers/font_dialog/append_color_title {trigger_id:"mail"}
function pandamium:triggers/font_dialog/append_palette {trigger_id:"mail",section:1}
function pandamium:triggers/font_dialog/append_color_modes {trigger_id:"mail",section:1}
