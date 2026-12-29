# arguments: username
$execute unless data storage pandamium.db.players:data username_indexes."$(username)" run return run tellraw @s [{text:"[admin]",color:"dark_red"},{text:' There is no tracked user with the username "$(username)"!',color:"red"}]
$execute if score $(username) can_create_warp matches 1 run return run tellraw @s [{text:"[admin]",color:"dark_red"},{text:" ",color:"red",extra:[{text:"$(username)",color:"yellow"}," already has an explicit warp-creation grant!"]}]
$scoreboard players set $(username) can_create_warp 1
$tellraw @s [{text:"[admin]",color:"dark_green"},{text:" Granted ",color:"green",extra:[{text:"$(username)",color:"aqua"}," permission to create a warp!"]}]
