# arguments: username, ticks (computed by ../add.mcfunction)
# Adds the given number of playtime ticks to total + monthly + yearly counters.
$scoreboard players add $(username) playtime_ticks $(ticks)
$scoreboard players add $(username) monthly_playtime_ticks $(ticks)
$scoreboard players add $(username) yearly_playtime_ticks $(ticks)
# update place on the playtime leaderboards (unless blocked)
#$execute if score $(username) playtime_ticks matches 0.. run function pandamium:impl/leaderboards/update_user_place/main {username:"$(username)",type:"total_playtime"}
#$execute if score $(username) playtime_ticks matches 0.. run function pandamium:impl/leaderboards/update_user_place/main {username:"$(username)",type:"monthly_playtime"}
#$execute if score $(username) playtime_ticks matches 0.. run function pandamium:impl/leaderboards/update_user_place/main {username:"$(username)",type:"yearly_playtime"}
#$execute if score $(username) playtime_ticks matches 0.. run function pandamium:misc/leaderboards/refresh_holograms
