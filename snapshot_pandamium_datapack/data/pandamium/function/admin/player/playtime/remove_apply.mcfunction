# arguments: username, ticks (computed by ../remove.mcfunction)
# Removes the given number of playtime ticks from total + monthly + yearly counters (floors at 0).
$scoreboard players remove $(username) playtime_ticks $(ticks)
$execute unless score $(username) monthly_playtime_ticks matches ..0 run scoreboard players remove $(username) monthly_playtime_ticks $(ticks)
$execute unless score $(username) yearly_playtime_ticks matches ..0 run scoreboard players remove $(username) yearly_playtime_ticks $(ticks)
$execute unless score $(username) playtime_ticks matches 1.. run scoreboard players set $(username) playtime_ticks 0
$execute unless score $(username) monthly_playtime_ticks matches 1.. run scoreboard players set $(username) monthly_playtime_ticks 0
$execute unless score $(username) yearly_playtime_ticks matches 1.. run scoreboard players set $(username) yearly_playtime_ticks 0
# update place on the playtime leaderboards (unless blocked)
#$execute if score $(username) playtime_ticks matches 0.. run function pandamium:impl/leaderboards/update_user_place/main {username:"$(username)",type:"total_playtime"}
#$execute if score $(username) playtime_ticks matches 0.. run function pandamium:impl/leaderboards/update_user_place/main {username:"$(username)",type:"monthly_playtime"}
#$execute if score $(username) playtime_ticks matches 0.. run function pandamium:impl/leaderboards/update_user_place/main {username:"$(username)",type:"yearly_playtime"}
#$execute if score $(username) playtime_ticks matches 0.. run function pandamium:misc/leaderboards/refresh_holograms
