# arguments: username, amount
# Removes votes from a player's total + monthly + yearly vote counters (floors at 0).
function pandamium:utils/get/username
scoreboard players operation <id> variable = @s id
$tellraw @a[scores={send_extra_debug_info=1..},predicate=!pandamium:matches_id] [{color:"gray",italic:true,text:"["},{color:"gray",storage:"pandamium:temp",nbt:"username",interpret:true},': admin player/votes/remove {username:"$(username)",amount:$(amount)}]']
$execute unless data storage pandamium.db.players:data username_indexes."$(username)" run return run tellraw @s [{text:"[Admin]",color:"dark_red"},{text:" Could not remove votes from $(username)! No users with that name exist in the [players] database.",color:"red"}]
$execute unless score $(username) votes matches 1.. run return run tellraw @s [{text:"[Admin]",color:"dark_red"},{text:" Could not remove votes from $(username)! That user does not have any votes to remove.",color:"red"}]
# decrease player stats (floor at 0)
$scoreboard players remove $(username) votes $(amount)
$execute unless score $(username) monthly_votes matches ..0 run scoreboard players remove $(username) monthly_votes $(amount)
$execute unless score $(username) yearly_votes matches ..0 run scoreboard players remove $(username) yearly_votes $(amount)
$execute unless score $(username) votes matches 1.. run scoreboard players set $(username) votes 0
$execute unless score $(username) monthly_votes matches 1.. run scoreboard players set $(username) monthly_votes 0
$execute unless score $(username) yearly_votes matches 1.. run scoreboard players set $(username) yearly_votes 0
# update place on voting leaderboards (unless blocked)
#$execute if score $(username) playtime_ticks matches 0.. run function pandamium:impl/leaderboards/update_user_place/main {username:"$(username)",type:"total_votes"}
#$execute if score $(username) playtime_ticks matches 0.. run function pandamium:impl/leaderboards/update_user_place/main {username:"$(username)",type:"monthly_votes"}
#$execute if score $(username) playtime_ticks matches 0.. run function pandamium:impl/leaderboards/update_user_place/main {username:"$(username)",type:"yearly_votes"}
#$execute if score $(username) playtime_ticks matches 0.. run function pandamium:misc/leaderboards/refresh_holograms
# advancement progress
$function pandamium:misc/update_rank_advancement_progress/from_username {username:"$(username)"}
# feedback
$return run tellraw @s [{text:"[Admin]",color:"dark_green"},{text:" Removed $(amount) vote(s) from $(username)! They now have ",color:"green",extra:[{score:{name:"$(username)",objective:"votes"}}," vote(s).\nNeed to remove any of their reward credits? ",{text:"[Click Here]",color:"aqua",click_event:{action:"suggest_command",command:"/scoreboard players remove $(username) reward_credits $(amount)"}}]}]
