execute if entity @s[tag=pose.locked] unless score <pose> variable matches -403 run scoreboard players set <returned> variable 1
execute if entity @s[tag=pose.locked] unless score <pose> variable matches -403 unless score @a[tag=source,limit=1] font.dialog_active matches 1 store success score <returned> variable run tellraw @a[tag=source,limit=1] [{"text":"[Pose]","color":"dark_red"},{"text":" The armour stand you are looking at is locked!","color":"red"}]
execute if entity @s[tag=pose.locked] unless score <pose> variable matches -403 if score @a[tag=source,limit=1] font.dialog_active matches 1 as @a[tag=source,limit=1] run function pandamium:triggers/font_dialog/pose_warning {text:"The armour stand you are looking at is locked!",close_dialog:"pandamium:triggers/pose/*"}
# Locked stands cannot be edited (unlock via staff override is -403, handled above).
execute if entity @s[tag=pose.locked] unless score <pose> variable matches -403 run return 0
execute if score <returned> variable matches 0 run function pandamium:triggers/pose/do_edit
# Store the armor stand's current pose type for dialog highlighting (AFTER edit so it reflects changes)
execute run scoreboard players operation <pose_type> variable = @s as_pose_type
execute run scoreboard players operation <head_pose_type> variable = @s as_head_pose_type
execute run scoreboard players operation <pose_type_var> variable = <pose_type> variable
execute run execute store result storage pandamium:temp pose.current_pose_type int 1 run scoreboard players get <pose_type_var> variable
