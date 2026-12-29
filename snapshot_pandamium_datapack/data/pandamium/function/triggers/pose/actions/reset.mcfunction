data merge entity @s {Pose:{Head:[],RightArm:[],LeftArm:[],Body:[],RightLeg:[],LeftLeg:[]}}
scoreboard players set @s as_pose_type 1
scoreboard players set @s as_head_pose_type 0
execute if score @a[tag=source,limit=1] font.dialog_active matches 1 run scoreboard players set <returned> variable 1
execute store success score <returned> variable unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{text:"[Pose]",color:"dark_green"},{text:" Reset ",color:"aqua"},{text:" target's pose!",color:"green"}]
scoreboard players set <sound> variable 1
