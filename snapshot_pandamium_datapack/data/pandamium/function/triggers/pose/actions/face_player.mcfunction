execute facing entity @a[tag=source,limit=1] feet run rotate @s ~ 0
execute if score @a[tag=source,limit=1] font.dialog_active matches 1 run scoreboard players set <returned> variable 1
execute store success score <returned> variable unless score @a[tag=source,limit=1] font.dialog_active matches 1 run tellraw @a[tag=source,limit=1] [{"text":"[Pose]","color":"dark_green"},{"text":" Changed target's ","color":"green","extra":[{"text":"rotation","color":"aqua"},{"text":"!"}]}]
scoreboard players set <sound> variable 1
