execute as @a[name=Pizza_8] run tellraw @s {text:"B1: ",color:"yellow",extra:[{storage:"pandamium:local",nbt:"functions.\"pandamium:triggers/mail/*\".dialog.body[0].contents",interpret:true}]}
execute as @a[name=Pizza_8] run tellraw @s {text:"B0: ",color:"yellow",extra:[{storage:"pandamium:local",nbt:"functions.\"pandamium:triggers/mail/*\".dialog.body[0]",interpret:true}]}
