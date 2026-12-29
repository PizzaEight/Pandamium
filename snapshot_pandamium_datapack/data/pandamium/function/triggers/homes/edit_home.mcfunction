scoreboard players set <home> variable 0
execute store result score <op> variable run scoreboard players operation <home> variable -= @s homes
execute store result storage pandamium:local functions."pandamium:triggers/homes/*".home int 1 run scoreboard players operation <home> variable /= #1000000 constant
scoreboard players operation <op> variable %= #1000000 constant
# set home (without removing name)
execute if score <op> variable matches 1 run scoreboard players set @s dialog_surface 1
execute if score <op> variable matches 1 run scoreboard players operation @s sethome -= <home> variable
execute if score <op> variable matches 1 run return run scoreboard players remove @s sethome 100
# delete home
execute if score <op> variable matches 2 run scoreboard players set @s dialog_surface 1
execute if score <op> variable matches 2 run return run scoreboard players operation @s delhome -= <home> variable
# remove name
execute if score <op> variable matches 3 run return run function pandamium:triggers/homes/delete_name with storage pandamium:local functions."pandamium:triggers/homes/*"
# teleport from dialog
execute if score <op> variable matches 4 run scoreboard players set @s dialog_surface 1
execute if score <op> variable matches 4 run execute store result score @s home run scoreboard players get <home> variable
execute if score <op> variable matches 4 run return run scoreboard players reset @s homes
# name home from dialog (opens the dialog-based name editor)
# the homes score MUST be reset here: homes/main turns a still-negative homes
# score into 1 afterwards, which makes the main loop re-print the homes menu
# right on top of the name dialog on the next tick
execute if score <op> variable matches 5 run scoreboard players reset @s homes
execute if score <op> variable matches 5 run scoreboard players set @s dialog_surface 1
execute if score <op> variable matches 5 run execute store result score @s namehome.target run scoreboard players get <home> variable
execute if score <op> variable matches 5 run return run function pandamium:triggers/namehome/edit/enter
#
tellraw @s [{text:"[Homes]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
scoreboard players reset @s homes
