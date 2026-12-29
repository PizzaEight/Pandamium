# Dialog-surface warning for a restricted (rank) trail pick: replaces the open Particles
# dialog with a warning notice instead of applying the trail. Sets <particles.rank_denied>
# so triggers/particles/logic stops after the trail call instead of rebuilding the dialog
# over this notice (or re-printing a chat menu). Done re-opens the Rank Banners page
# (dialog nav code 22 = page 13); chat-surface picks never reach this function (tellraw).
scoreboard players set <particles.rank_denied> variable 1
$dialog show @s {type:"minecraft:notice",title:"Particles",body:{type:"minecraft:plain_message",contents:"$(text)",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger particles set 22"}}}
