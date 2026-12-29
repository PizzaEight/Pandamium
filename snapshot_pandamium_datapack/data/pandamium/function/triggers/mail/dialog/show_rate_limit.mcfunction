# Dialog counterpart of check_if_mail_limited with the wait time resolved literally.
# Arguments: minutes, return_score.
$data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:notice",title:"Mail",external_title:"Mail",body:[{type:"minecraft:plain_message",contents:[{text:"[Mail]",color:"dark_red"},{text:" You may only send up to 10 mails per hour! Please wait at least ",color:"red"},{text:"$(minutes)",bold:true},{text:" minutes before sending another mail.",color:"red"}],width:400}],pause:false,after_action:"none",action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set $(return_score)"}}}
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
