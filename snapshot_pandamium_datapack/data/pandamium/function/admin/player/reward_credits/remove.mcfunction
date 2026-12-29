# arguments: username, amount
# Removes reward credits from a player (floors at 0).
function pandamium:utils/get/username
scoreboard players operation <id> variable = @s id
$tellraw @a[scores={send_extra_debug_info=1..},predicate=!pandamium:matches_id] [{color:"gray",italic:true,text:"["},{color:"gray",storage:"pandamium:temp",nbt:"username",interpret:true},': admin player/reward_credits/remove {username:"$(username)",amount:$(amount)}]']
$execute unless data storage pandamium.db.players:data username_indexes."$(username)" run return run tellraw @s [{text:"[Admin]",color:"dark_red"},{text:" Could not remove reward credits from $(username)! No users with that name exist in the [players] database.",color:"red"}]
$execute unless score $(username) reward_credits matches 1.. run return run tellraw @s [{text:"[Admin]",color:"dark_red"},{text:" Could not remove reward credits from $(username)! That user does not have any reward credits to remove.",color:"red"}]
# decrease player stats (floor at 0)
$scoreboard players remove $(username) reward_credits $(amount)
$execute unless score $(username) reward_credits matches 1.. run scoreboard players set $(username) reward_credits 0
# feedback
$return run tellraw @s [{text:"[Admin]",color:"dark_green"},{text:" Removed $(amount) reward credit(s) from $(username)! They now have ",color:"green",extra:[{score:{name:"$(username)",objective:"reward_credits"}}," reward credit(s)."]}]
