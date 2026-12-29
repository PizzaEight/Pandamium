execute in pandamium:staff_world run setblock 0 0 0 barrel{lock:{count:{max:-1}}} strict
scoreboard players set <cannot_swap> variable 0
execute if data entity @s {Invisible:1b} as @a[tag=source,limit=1] unless predicate pandamium:holding_anything_in_mainhand store success score <cannot_swap> variable run scoreboard players set <returned> variable 1
execute if score <cannot_swap> variable matches 1 if score @a[tag=source,limit=1] font.dialog_active matches 1 as @a[tag=source,limit=1] run function pandamium:triggers/font_dialog/pose_warning {text:"You cannot take items off of an armour stand while it is invisible!",close_dialog:"pandamium:triggers/pose/*"}
execute if score <cannot_swap> variable matches 1 unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @s [{text:"",color:"red"},{text:"[Pose]",color:"dark_red"},{text:" You cannot take items off of an armour stand while it is invisible!"}]
execute if score <cannot_swap> variable matches 0 if score <pose> variable matches -302 in pandamium:staff_world run item replace block 0 0 0 container.0 from entity @s armor.head
execute if score <cannot_swap> variable matches 0 if score <pose> variable matches -302 run item replace entity @s armor.head from entity @a[tag=source,limit=1] weapon.mainhand
execute if score <cannot_swap> variable matches 0 if score <pose> variable matches -302 run scoreboard players set <returned> variable 1
execute if score <cannot_swap> variable matches 0 if score <pose> variable matches -302 unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{text:"",color:"green"},{text:"[Pose]",color:"dark_green"}," Swapped out target's ",{text:"head",color:"aqua"}," slot!"]
execute if score <cannot_swap> variable matches 0 if score <pose> variable matches -303 in pandamium:staff_world run item replace block 0 0 0 container.0 from entity @s weapon.offhand
execute if score <cannot_swap> variable matches 0 if score <pose> variable matches -303 run item replace entity @s weapon.offhand from entity @a[tag=source,limit=1] weapon.mainhand
execute if score <cannot_swap> variable matches 0 if score <pose> variable matches -303 run scoreboard players set <returned> variable 1
execute if score <cannot_swap> variable matches 0 if score <pose> variable matches -303 unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{text:"",color:"green"},{text:"[Pose]",color:"dark_green"}," Swapped out target's ",{text:"off-hand",color:"aqua"}," slot!"]
execute if score <cannot_swap> variable matches 0 in pandamium:staff_world run item replace entity @a[tag=source,limit=1] weapon.mainhand from block 0 0 0 container.0
scoreboard players set <sound> variable 3
