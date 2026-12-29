function pandamium:utils/get/username
scoreboard players operation <id> variable = @s id
tellraw @a[scores={send_extra_debug_info=1..},predicate=!pandamium:matches_id] [{color:"gray",italic:true,text:"["},{color:"gray",storage:"pandamium:temp",nbt:"username",interpret:true},": namehome ",{score:{name:"@s",objective:"namehome"}},"]"]
execute store success score <surface> variable if score @s dialog_surface matches 1
scoreboard players reset @s dialog_surface
# Session gate: /trigger namehome is internal-only. It is enabled solely while a Name Home
# editor session is open (enable_everyones_triggers no longer enables it; edit/enter does),
# and namehome.target is set on entry and reset when the editor exits (homes code 1 in
# triggers/homes/logic). A typed /trigger namehome outside a session is silently dropped
# and NOT re-enabled. Inside a session the dispatch runs and the trigger is re-enabled
# below so the next editor button (which also runs `trigger namehome set ...`) works.
execute unless score @s namehome.target matches 1.. run return run scoreboard players reset @s namehome
function pandamium:triggers/namehome/logic
scoreboard players reset @s namehome
execute if score @s namehome.target matches 1.. run scoreboard players enable @s namehome
