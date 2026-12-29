# Dialog-surface warning/feedback notice for the pose trigger (mirrors item/sign/dye warnings).
# Also sets dialog_confirm_pending so pose/logic skips the immediate dialog rebuild — the
# notice is the response, and clicking "Ok" re-opens the main pose dialog via the notice action.
# Optional arg mode: "close" makes Ok simply close the dialog (no re-open) — used for warnings
# like "You are not looking at an armour stand!" where re-opening would loop forever.
# The macro form is required because both the command and behaviour depend on the argument.
scoreboard players set @s font.dialog_confirm_pending 1
$dialog show @s {type:"minecraft:notice",title:"Armour Stand Posing",body:{type:"minecraft:plain_message",contents:"$(text)",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:show_dialog",dialog:"$(close_dialog)"}}}
