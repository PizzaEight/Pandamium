# arguments: username, minutes
# Adds playtime (in minutes) to a player's total + monthly + yearly playtime tick counters.
# The tick conversion happens here, then the counters are updated by the _apply sub-function
# which receives the computed tick amount as a macro argument.
function pandamium:utils/get/username
scoreboard players operation <id> variable = @s id
$tellraw @a[scores={send_extra_debug_info=1..},predicate=!pandamium:matches_id] [{color:"gray",italic:true,text:"["},{color:"gray",storage:"pandamium:temp",nbt:"username",interpret:true},': admin player/playtime/add {username:"$(username)",minutes:$(minutes)}]']
$execute unless data storage pandamium.db.players:data username_indexes."$(username)" run return run tellraw @s [{text:"[Admin]",color:"dark_red"},{text:" Could not add playtime to $(username)! No users with that name exist in the [players] database.",color:"red"}]
# convert minutes -> ticks (20 ticks per second, 60 seconds per minute)
# stage minutes through storage -> fixed fake player (macro lines must not contain <> names)
$data modify storage pandamium:temp ap_minutes set value $(minutes)
execute store result score <warp.fb_i> variable run data get storage pandamium:temp ap_minutes
execute if score <warp.fb_i> variable matches ..0 run return run tellraw @s [{text:"[Admin]",color:"dark_red"},{text:" Could not add playtime: the amount must be positive.",color:"red"}]
scoreboard players operation <warp.fb_i> variable *= #1200 constant
data modify storage pandamium:temp ap_apply set value {}
$data modify storage pandamium:temp ap_apply.username set value "$(username)"
execute store result storage pandamium:temp ap_apply.ticks int 1 run scoreboard players get <warp.fb_i> variable
function pandamium:admin/player/playtime/add_apply with storage pandamium:temp ap_apply
# advancement progress
$function pandamium:misc/update_rank_advancement_progress/from_username {username:"$(username)"}
# feedback
$return run tellraw @s [{text:"[Admin]",color:"dark_green"},{text:" Added $(minutes) minute(s) of playtime to $(username)! They now have ",color:"green",extra:[{score:{name:"$(username)",objective:"playtime_ticks"}}," tick(s) of playtime."]}]
