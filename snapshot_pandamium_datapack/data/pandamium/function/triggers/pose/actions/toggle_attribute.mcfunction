# Toggle attributes properly - if 1 set to 0, if 0 set to 1
# ShowArms (-101)
execute if score <pose> variable matches -101 run execute store result score <value> variable run data get entity @s ShowArms 1
execute if score <pose> variable matches -101 if score <value> variable matches 1 run data merge entity @s {ShowArms:0b}
execute if score <pose> variable matches -101 if score <value> variable matches 1 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -101 if score <value> variable matches 0 run data merge entity @s {ShowArms:1b}
execute if score <pose> variable matches -101 if score <value> variable matches 0 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -101 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1.. run scoreboard players set <returned> variable 1
execute if score <pose> variable matches -101 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1.. run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -101 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1 run function pandamium:triggers/font_dialog/pose_warning {text:"Set target's ShowArms attribute to False!",close_dialog:"pandamium:triggers/pose/*"}
execute if score <pose> variable matches -101 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run function pandamium:triggers/font_dialog/pose_warning {text:"Set target's ShowArms attribute to True!",close_dialog:"pandamium:triggers/pose/*"}
execute if score <pose> variable matches -101 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run scoreboard players set <returned> variable 1
execute if score <pose> variable matches -101 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -101 if score <value> variable matches 1 store success score <returned> variable unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{"text":"","color":"green"},{"text":"[Pose]","color":"dark_green"},{"text":" Set target's "},{"text":"ShowArms","color":"aqua"},{"text":" attribute to "},{"text":"False","color":"yellow","bold":true},{"text":"!"}]
execute if score <pose> variable matches -101 if score <value> variable matches 0 store success score <returned> variable unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{"text":"","color":"green"},{"text":"[Pose]","color":"dark_green"},{"text":" Set target's "},{"text":"ShowArms","color":"aqua"},{"text":" attribute to "},{"text":"True","color":"yellow","bold":true},{"text":"!"}]

# NoBasePlate (-102)
execute if score <pose> variable matches -102 run execute store result score <value> variable run data get entity @s NoBasePlate 1
execute if score <pose> variable matches -102 if score <value> variable matches 1 run data merge entity @s {NoBasePlate:0b}
execute if score <pose> variable matches -102 if score <value> variable matches 1 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -102 if score <value> variable matches 0 run data merge entity @s {NoBasePlate:1b}
execute if score <pose> variable matches -102 if score <value> variable matches 0 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -102 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1.. run scoreboard players set <returned> variable 1
execute if score <pose> variable matches -102 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1.. run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -102 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1 run function pandamium:triggers/font_dialog/pose_warning {text:"Set target's NoBasePlate attribute to False!",close_dialog:"pandamium:triggers/pose/*"}
execute if score <pose> variable matches -102 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run function pandamium:triggers/font_dialog/pose_warning {text:"Set target's NoBasePlate attribute to True!",close_dialog:"pandamium:triggers/pose/*"}
execute if score <pose> variable matches -102 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run scoreboard players set <returned> variable 1
execute if score <pose> variable matches -102 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -102 if score <value> variable matches 1 store success score <returned> variable unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{"text":"","color":"green"},{"text":"[Pose]","color":"dark_green"},{"text":" Set target's "},{"text":"NoBasePlate","color":"aqua"},{"text":" attribute to "},{"text":"False","color":"yellow","bold":true},{"text":"!"}]
execute if score <pose> variable matches -102 if score <value> variable matches 0 store success score <returned> variable unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{"text":"","color":"green"},{"text":"[Pose]","color":"dark_green"},{"text":" Set target's "},{"text":"NoBasePlate","color":"aqua"},{"text":" attribute to "},{"text":"True","color":"yellow","bold":true},{"text":"!"}]

# NoGravity (-103)
execute if score <pose> variable matches -103 run execute store result score <value> variable run data get entity @s NoGravity 1
execute if score <pose> variable matches -103 if score <value> variable matches 1 run data merge entity @s {NoGravity:0b}
execute if score <pose> variable matches -103 if score <value> variable matches 1 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -103 if score <value> variable matches 0 run data merge entity @s {NoGravity:1b}
execute if score <pose> variable matches -103 if score <value> variable matches 0 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -103 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1.. run scoreboard players set <returned> variable 1
execute if score <pose> variable matches -103 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1.. run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -103 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1 run function pandamium:triggers/font_dialog/pose_warning {text:"Set target's NoGravity attribute to False!",close_dialog:"pandamium:triggers/pose/*"}
execute if score <pose> variable matches -103 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run function pandamium:triggers/font_dialog/pose_warning {text:"Set target's NoGravity attribute to True!",close_dialog:"pandamium:triggers/pose/*"}
execute if score <pose> variable matches -103 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run scoreboard players set <returned> variable 1
execute if score <pose> variable matches -103 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -103 if score <value> variable matches 1 store success score <returned> variable unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{"text":"","color":"green"},{"text":"[Pose]","color":"dark_green"},{"text":" Set target's "},{"text":"NoGravity","color":"aqua"},{"text":" attribute to "},{"text":"False","color":"yellow","bold":true},{"text":"!"}]
execute if score <pose> variable matches -103 if score <value> variable matches 0 store success score <returned> variable unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{"text":"","color":"green"},{"text":"[Pose]","color":"dark_green"},{"text":" Set target's "},{"text":"NoGravity","color":"aqua"},{"text":" attribute to "},{"text":"True","color":"yellow","bold":true},{"text":"!"}]

# Small (-104)
execute if score <pose> variable matches -104 run execute store result score <value> variable run data get entity @s Small 1
execute if score <pose> variable matches -104 if score <value> variable matches 1 run data merge entity @s {Small:0b}
execute if score <pose> variable matches -104 if score <value> variable matches 1 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -104 if score <value> variable matches 0 run data merge entity @s {Small:1b}
execute if score <pose> variable matches -104 if score <value> variable matches 0 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -104 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1.. run scoreboard players set <returned> variable 1
execute if score <pose> variable matches -104 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1.. run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -104 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1 run function pandamium:triggers/font_dialog/pose_warning {text:"Set target's Small attribute to False!",close_dialog:"pandamium:triggers/pose/*"}
execute if score <pose> variable matches -104 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run function pandamium:triggers/font_dialog/pose_warning {text:"Set target's Small attribute to True!",close_dialog:"pandamium:triggers/pose/*"}
execute if score <pose> variable matches -104 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run scoreboard players set <returned> variable 1
execute if score <pose> variable matches -104 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -104 if score <value> variable matches 1 store success score <returned> variable unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{"text":"","color":"green"},{"text":"[Pose]","color":"dark_green"},{"text":" Set target's "},{"text":"Small","color":"aqua"},{"text":" attribute to "},{"text":"False","color":"yellow","bold":true},{"text":"!"}]
execute if score <pose> variable matches -104 if score <value> variable matches 0 store success score <returned> variable unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{"text":"","color":"green"},{"text":"[Pose]","color":"dark_green"},{"text":" Set target's "},{"text":"Small","color":"aqua"},{"text":" attribute to "},{"text":"True","color":"yellow","bold":true},{"text":"!"}]

# CustomNameVisible (-105)
execute if score <pose> variable matches -105 run execute store result score <value> variable run data get entity @s CustomNameVisible 1
execute if score <pose> variable matches -105 if score <value> variable matches 1 run data merge entity @s {CustomNameVisible:0b}
execute if score <pose> variable matches -105 if score <value> variable matches 1 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -105 if score <value> variable matches 0 run data merge entity @s {CustomNameVisible:1b}
execute if score <pose> variable matches -105 if score <value> variable matches 0 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -105 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1.. run scoreboard players set <returned> variable 1
execute if score <pose> variable matches -105 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1.. run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -105 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1 run function pandamium:triggers/font_dialog/pose_warning {text:"Set target's CustomNameVisible attribute to False!",close_dialog:"pandamium:triggers/pose/*"}
execute if score <pose> variable matches -105 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run function pandamium:triggers/font_dialog/pose_warning {text:"Set target's CustomNameVisible attribute to True!",close_dialog:"pandamium:triggers/pose/*"}
execute if score <pose> variable matches -105 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run scoreboard players set <returned> variable 1
execute if score <pose> variable matches -105 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -105 if score <value> variable matches 1 store success score <returned> variable unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{"text":"","color":"green"},{"text":"[Pose]","color":"dark_green"},{"text":" Set target's "},{"text":"CustomNameVisible","color":"aqua"},{"text":" attribute to "},{"text":"False","color":"yellow","bold":true},{"text":"!"}]
execute if score <pose> variable matches -105 if score <value> variable matches 0 store success score <returned> variable unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{"text":"","color":"green"},{"text":"[Pose]","color":"dark_green"},{"text":" Set target's "},{"text":"CustomNameVisible","color":"aqua"},{"text":" attribute to "},{"text":"True","color":"yellow","bold":true},{"text":"!"}]

# Invisible (-106)
execute if score <pose> variable matches -106 run function pandamium:triggers/pose/actions/toggle_invisible

# HasVisualFire (-107)
execute if score <pose> variable matches -107 run execute store result score <value> variable run data get entity @s HasVisualFire 1
execute if score <pose> variable matches -107 if score <value> variable matches 1 run data merge entity @s {HasVisualFire:0b}
execute if score <pose> variable matches -107 if score <value> variable matches 1 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -107 if score <value> variable matches 0 run data merge entity @s {HasVisualFire:1b}
execute if score <pose> variable matches -107 if score <value> variable matches 0 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -107 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1.. run scoreboard players set <returned> variable 1
execute if score <pose> variable matches -107 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1.. run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -107 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 1 run function pandamium:triggers/font_dialog/pose_warning {text:"Set target's HasVisualFire attribute to False!",close_dialog:"pandamium:triggers/pose/*"}
execute if score <pose> variable matches -107 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run function pandamium:triggers/font_dialog/pose_warning {text:"Set target's HasVisualFire attribute to True!",close_dialog:"pandamium:triggers/pose/*"}
execute if score <pose> variable matches -107 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run scoreboard players set <returned> variable 1
execute if score <pose> variable matches -107 if score @a[tag=source,limit=1] font.dialog_active matches 1 if score <value> variable matches 0 run scoreboard players set <sound> variable 1
execute if score <pose> variable matches -107 if score <value> variable matches 1 store success score <returned> variable unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{"text":"","color":"green"},{"text":"[Pose]","color":"dark_green"},{"text":" Set target's "},{"text":"HasVisualFire","color":"aqua"},{"text":" attribute to "},{"text":"False","color":"yellow","bold":true},{"text":"!"}]
execute if score <pose> variable matches -107 if score <value> variable matches 0 store success score <returned> variable unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{"text":"","color":"green"},{"text":"[Pose]","color":"dark_green"},{"text":" Set target's "},{"text":"HasVisualFire","color":"aqua"},{"text":" attribute to "},{"text":"True","color":"yellow","bold":true},{"text":"!"}]