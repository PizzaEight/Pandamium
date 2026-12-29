execute if entity @s[tag=!pose.locked] if score @a[tag=source,limit=1] font.dialog_active matches 1 as @a[tag=source,limit=1] run function pandamium:triggers/font_dialog/pose_warning {text:"The armour stand you are looking at is not locked!",close_dialog:"pandamium:triggers/pose/*"}
execute if entity @s[tag=!pose.locked] unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{text:"[Pose]",color:"dark_red"},{text:" The armour stand you are looking at is not locked!",color:"red"}]
execute if entity @s[tag=!pose.locked] run scoreboard players set <returned> variable 1
execute if score <returned> variable matches 1 run return 0
tag @s remove pose.locked
particle witch ~ ~0.8 ~ 0.1 0.5 0.1 0 10
execute if score @a[tag=source,limit=1] font.dialog_active matches 1 run scoreboard players set <returned> variable 1
execute unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{text:"[Pose]",color:"dark_green"},{text:" Unlocked",color:"aqua"},{text:" the targetted armour stand!",color:"green"}]
execute if score @a[tag=source,limit=1] font.dialog_active matches 1 as @a[tag=source,limit=1] run function pandamium:triggers/font_dialog/pose_warning {text:"Unlocked the targetted armour stand!",close_dialog:"pandamium:triggers/pose/*"}
scoreboard players set <sound> variable 4
