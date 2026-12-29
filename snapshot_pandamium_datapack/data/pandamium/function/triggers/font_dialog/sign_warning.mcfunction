# Dialog-surface warning notice for the sign_font trigger: replaces the open dialog with a
# warning dialog, and OK reopens the font dialog from scratch (matches the not-looking-at-a-sign UX).
# Chat-surface (print menu) warnings keep their tellraw equivalents in the trigger logic.
# Optional arg: close_dialog - dialog to show on OK click (default: reopen sign_font dialog)
$dialog show @s {type:"minecraft:notice",title:"Sign Font",body:{type:"minecraft:plain_message",contents:"$(text)",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:show_dialog",dialog:"$(close_dialog)"}}}