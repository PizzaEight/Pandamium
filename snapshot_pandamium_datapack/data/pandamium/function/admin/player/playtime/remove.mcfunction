# arguments: username, minutes
# Removes playtime (in minutes) from a player's total + monthly + yearly playtime tick counters.
# The tick conversion happens here, then the counters are updated by the _apply sub-function
# which receives the computed tick amount as a macro argument.
function pandamium:utils/get/username
scoreboard players operation <id> variable = @s id
$tellraw @a[scores={send_extra_debug_info=1..},predicate=!pandamium:matches_id] [{color:"gray",italic:true,text:"["},{color:"gray",storage:"pandamium:temp",nbt:"username",interpret:true},': admin player/playtime/remove {username:"$(username)",minutes:$(minutes)}]']
$execute unless data storage pandamium.db.players:data username_indexes."$(username)" run return run tellraw @s [{text:"[Admin]",color:"dark_red"},{text:" Could not remove playtime from $(username)! No users with that name exist in the [players] database.",color:"red"}]
# convert minutes -> ticks (20 ticks per second, 60 seconds per minute)
$data modify storage pandamium:temp rp_minutes set value $(minutes)
execute store result score <warp.fb_i> variable run data get storage pandamium:temp rp_minutes
execute if score <warp.fb_i> variable matches ..0 run return run tellraw @s [{text:"[Admin]",color:"dark_red"},{text:" Could not remove playtime: the amount must be positive.",color:"red"}]
$execute unless score $(username) playtime_ticks matches 1.. run return run tellraw @s [{text:"[Admin]",color:"dark_red"},{text:" Could not remove playtime from $(username)! That user does not have any playtime to remove.",color:"red"}]
scoreboard players operation <warp.fb_i> variable *= #1200 constant
data modify storage pandamium:temp rp_apply set value {}
$data modify storage pandamium:temp rp_apply.username set value "$(username)"
execute store result storage pandamium:temp rp_apply.ticks int 1 run scoreboard players get <warp.fb_i> variable
function pandamium:admin/player/playtime/remove_apply with storage pandamium:temp rp_apply
# advancement progress
$function pandamium:misc/update_rank_advancement_progress/from_username {username:"$(username)"}
# feedback
$return run tellraw @s [{text:"[Admin]",color:"dark_green"},{text:" Removed $(minutes) minute(s) of playtime from $(username)! They now have ",color:"green",extra:[{score:{name:"$(username)",objective:"playtime_ticks"}}," tick(s) of playtime."]}]
