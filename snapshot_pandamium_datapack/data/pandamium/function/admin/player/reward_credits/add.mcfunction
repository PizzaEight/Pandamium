# arguments: username, amount
# Adds reward credits to a player.
function pandamium:utils/get/username
scoreboard players operation <id> variable = @s id
$tellraw @a[scores={send_extra_debug_info=1..},predicate=!pandamium:matches_id] [{color:"gray",italic:true,text:"["},{color:"gray",storage:"pandamium:temp",nbt:"username",interpret:true},': admin player/reward_credits/add {username:"$(username)",amount:$(amount)}]']
$execute unless data storage pandamium.db.players:data username_indexes."$(username)" run return run tellraw @s [{text:"[Admin]",color:"dark_red"},{text:" Could not add reward credits to $(username)! No users with that name exist in the [players] database.",color:"red"}]
scoreboard players set <warp.fb_i> variable 0
$scoreboard players add $(username) reward_credits $(amount)
# feedback
$return run tellraw @s [{text:"[Admin]",color:"dark_green"},{text:" Added $(amount) reward credit(s) to $(username)! They now have ",color:"green",extra:[{score:{name:"$(username)",objective:"reward_credits"}}," reward credit(s)."]}]
