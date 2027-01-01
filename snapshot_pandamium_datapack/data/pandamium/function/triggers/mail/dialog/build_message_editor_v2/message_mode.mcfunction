# Message-only mode keeps the same line-based editor and style/color toolbar.
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:multi_action",title:"Set Mail Message",external_title:"Set Mail Message",body:[{type:"minecraft:plain_message",contents:[{text:"Add text to build the message. Styles and colors apply to its last segment.\n(Text cannot contain \" or \\)",color:"gold"}],width:400}],pause:false,after_action:"none",exit_action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -22"}},columns:2,inputs:[{type:"minecraft:text",key:"text",label:"Text Segment",width:350,max_length:400}],actions:[{label:"Add Text Segment",tooltip:"Add the typed text segment to the mail message",action:{type:"minecraft:dynamic/custom",id:"pandamium:run_function",additions:{command:"pandamium:triggers/mail/dialog/message_editor_v2/add_message_line"}}}]}
data remove storage pandamium:temp mail_editor_init_space
execute if data storage pandamium.db.mail:io selected.entry.data.message.extra[0] run data modify storage pandamium:temp mail_editor_init_space set value 1b
execute unless data storage pandamium.db.mail:io selected.entry.data.message.extra[0] if data storage pandamium.db.mail:io selected.entry.data.message.text unless data storage pandamium.db.mail:io selected.entry.data.message{text:""} run data modify storage pandamium:temp mail_editor_init_space set value 1b
data remove storage pandamium:temp mail_editor_probe
execute if data storage pandamium.db.mail:io selected.entry.data.message run data modify storage pandamium:temp mail_editor_probe set from storage pandamium.db.mail:io selected.entry.data.message
execute store success score <mail_editor_is_str> variable run data modify storage pandamium:temp mail_editor_probe.probe set value 0
execute if data storage pandamium:temp mail_editor_probe if score <mail_editor_is_str> variable matches 0 unless data storage pandamium:temp {mail_editor_probe:""} run data modify storage pandamium:temp mail_editor_init_space set value 1b
data remove storage pandamium:temp mail_editor_last
execute if data storage pandamium.db.mail:io selected.entry.data.message.extra[-1] run data modify storage pandamium:temp mail_editor_last set from storage pandamium.db.mail:io selected.entry.data.message.extra[-1]
execute if data storage pandamium:temp {mail_editor_init_space:1b} unless data storage pandamium:temp {mail_editor_last:"\n"} run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.inputs[0].initial set value " "
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""}],width:400}
execute if data storage pandamium.db.mail:io selected.entry.data.message run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append from storage pandamium.db.mail:io selected.entry.data.message
execute unless data storage pandamium.db.mail:io selected.entry.data.message run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"No message",color:"gray",italic:true}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"Lines: ",color:"gray"},{text:"[Next Line]",color:"green",hover_event:{action:"show_text",value:"Add a line break after the last segment"},click_event:{action:"run_command",command:"trigger mail set -44"}},{text:"  "},{text:"[Remove Last Segment]",color:"red",hover_event:{action:"show_text",value:"Remove the last segment of the message"},click_event:{action:"run_command",command:"trigger mail set -47"}},{text:"  "},{text:"[Clear Message]",color:"dark_red",hover_event:{action:"show_text",value:"Clear the entire message"},click_event:{action:"run_command",command:"trigger mail set -48"}}],width:400}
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
