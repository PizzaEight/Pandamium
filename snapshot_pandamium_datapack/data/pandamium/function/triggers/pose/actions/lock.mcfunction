tag @s add pose.locked
particle witch ~ ~0.8 ~ 0.1 0.5 0.1 0 10
execute if score @a[tag=source,limit=1] font.dialog_active matches 1 run scoreboard players set <returned> variable 1
execute store success score <returned> variable unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{text:"[Pose]",color:"dark_green"},{text:" Locked",color:"aqua"},{text:" target's pose!",color:"green"}]
execute if score @a[tag=source,limit=1] font.dialog_active matches 1 as @a[tag=source,limit=1] run function pandamium:triggers/font_dialog/pose_warning {text:"Locked target's pose!",close_dialog:"pandamium:triggers/pose/*"}
scoreboard players set <sound> variable 1
