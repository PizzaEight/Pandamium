# Entry for the pose dialog: only opens when looking at an armour stand, else shows the warning
# notice (matching the "You are not looking at an armour stand!" chat error of the chat menu flow).
execute anchored eyes positioned ^ ^ ^ summon snowball run function pandamium:triggers/pose/dialog/read_target
# Keep the freshly read target NBT for the dialog build (toggle highlights read pose.dialog_nbt).
execute if score <hit_target> variable matches 0 run return run function pandamium:triggers/font_dialog/pose_warning {text:"You are not looking at an armour stand!",close_dialog:"pandamium:supporter_features"}
execute if score <hit_target> variable matches 1 run scoreboard players set @s font.dialog_active 1
execute if score <hit_target> variable matches 1 run scoreboard players set @s font.dialog_source 5
# Restrictions already checked in logic.mcfunction before this runs
execute if score <hit_target> variable matches 1 run function pandamium:triggers/pose/dialog/build