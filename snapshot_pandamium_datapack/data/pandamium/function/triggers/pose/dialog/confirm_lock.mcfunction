# Lock confirmation dialog for the pose trigger (shown when using the dialog menu).
# Uses a confirmation dialog so the player gets an explicit Yes/No choice.
# - Yes runs `trigger pose set -402` to confirm the lock (the lock notice then shows).
# - No runs `trigger pose set -73` (preserve) to simply re-open the main pose dialog.
scoreboard players set @s font.dialog_confirm_pending 1
dialog show @s {type:"minecraft:confirmation",title:"Armour Stand Posing",body:{type:"minecraft:plain_message",contents:"Are you sure you want to permanently lock the state of the armour stand you are looking at?",width:400},yes:{label:"Yes",action:{type:"minecraft:run_command",command:"trigger pose set -402"}},no:{label:"No",action:{type:"minecraft:run_command",command:"trigger pose set -73"}}}
