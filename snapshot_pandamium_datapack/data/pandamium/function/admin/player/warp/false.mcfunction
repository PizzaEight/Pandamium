# arguments: username
$execute unless data storage pandamium.db.players:data username_indexes."$(username)" run return run tellraw @s [{text:"[admin]",color:"dark_red"},{text:' There is no tracked user with the username "$(username)"!',color:"red"}]
$scoreboard players reset $(username) can_create_warp
$tellraw @s [{text:"[admin]",color:"dark_green"},{text:" Revoked ",color:"green",extra:[{text:"$(username)",color:"aqua"},"'s explicit warp-creation grant. Supporter access, if present, still applies!"]}]
