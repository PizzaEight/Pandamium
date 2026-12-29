# Dialog rendering of chat's "N Result(s) for \"search\":" result heading.
$execute if score <results> variable matches 1 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:'1 Result for "$(search)": ',color:"green"}],width:400}
$execute if score <results> variable matches 2.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:'$(result_count) Results for "$(search)": ',color:"green"}],width:400}
