# Entry point for the `warp` trigger.
# Resets and re-enables `warp` after `logic` runs.
function pandamium:utils/get/username
tellraw @a[scores={send_extra_debug_info=1..},predicate=!pandamium:matches_id] [{color:"gray",italic:true,text:"["},{color:"gray",storage:"pandamium:temp",nbt:"username",interpret:true},": warp ",{score:{name:"@s",objective:"warp"}},"]"]
function pandamium:triggers/warp/logic
scoreboard players reset @s warp
scoreboard players enable @s warp
