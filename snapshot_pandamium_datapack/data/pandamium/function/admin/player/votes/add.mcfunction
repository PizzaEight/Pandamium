# arguments: username, amount
# Adds votes to a player's total + monthly + yearly vote counters.
function pandamium:utils/get/username
scoreboard players operation <id> variable = @s id
$tellraw @a[scores={send_extra_debug_info=1..},predicate=!pandamium:matches_id] [{color:"gray",italic:true,text:"["},{color:"gray",storage:"pandamium:temp",nbt:"username",interpret:true},': admin player/votes/add {username:"$(username)",amount:$(amount)}]']
$execute unless data storage pandamium.db.players:data username_indexes."$(username)" run return run tellraw @s [{text:"[Admin]",color:"dark_red"},{text:" Could not add votes to $(username)! No users with that name exist in the [players] database.",color:"red"}]
$execute if score <va_amount> variable matches ..0 run return run tellraw @s [{text:"[Admin]",color:"dark_red"},{text:" Could not add votes to $(username)! The amount must be positive.",color:"red"}]
# increase player stats
$scoreboard players add $(username) votes $(amount)
$scoreboard players add $(username) monthly_votes $(amount)
$scoreboard players add $(username) yearly_votes $(amount)
# update place on voting leaderboards (unless blocked)
#$execute if score $(username) playtime_ticks matches 0.. run function pandamium:impl/leaderboards/update_user_place/main {username:"$(username)",type:"total_votes"}
#$execute if score $(username) playtime_ticks matches 0.. run function pandamium:impl/leaderboards/update_user_place/main {username:"$(username)",type:"monthly_votes"}
#$execute if score $(username) playtime_ticks matches 0.. run function pandamium:impl/leaderboards/update_user_place/main {username:"$(username)",type:"yearly_votes"}
#$execute if score $(username) playtime_ticks matches 0.. run function pandamium:misc/leaderboards/refresh_holograms
# advancement progress
$function pandamium:misc/update_rank_advancement_progress/from_username {username:"$(username)"}
# feedback
$return run tellraw @s [{text:"[Admin]",color:"dark_green"},{text:" Added $(amount) vote(s) to $(username)! They now have ",color:"green",extra:[{score:{name:"$(username)",objective:"votes"}}," vote(s).\nNeed to give them reward credits for the added votes? ",{text:"[Click Here]",color:"aqua",click_event:{action:"suggest_command",command:"/function pandamium:admin/player/reward_credits/add {username:\"$(username)\",amount:$(amount)}"}}]}]
