# Dialog-surface warning notice for the item_font trigger: replaces the open dialog with a
# warning dialog. OK reopens the item_font dialog from scratch (matches the not-holding-an-item UX).
# Chat-surface (print menu) warnings keep their tellraw equivalents in the trigger logic.
$dialog show @s {type:"minecraft:notice",title:"Item Font",body:{type:"minecraft:plain_message",contents:"$(text)",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger item_font set 1"}}}