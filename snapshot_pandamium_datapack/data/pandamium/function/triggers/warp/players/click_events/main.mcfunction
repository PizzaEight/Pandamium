# Resolves a player-owned Add Players dialog button.
scoreboard players operation <click_event_id> variable = @s warp
scoreboard players operation <click_event_id> variable *= #-1 constant
scoreboard players remove <click_event_id> variable 2146000000
execute store result storage pandamium:templates macro.click_event_id.click_event_id int 1 run scoreboard players get <click_event_id> variable
function pandamium:utils/database/click_events/load/from_click_event_id with storage pandamium:templates macro.click_event_id
execute unless data storage pandamium.db.click_events:io selected.entry run return 0
execute if data storage pandamium.db.click_events:io selected.entry{expired:1b} run return 0
execute store result score <warp.click_owner> variable run data get storage pandamium.db.click_events:io selected.entry.owner.id
execute unless score <warp.click_owner> variable = @s id run return 0
execute unless data storage pandamium.db.click_events:io selected.entry{trigger:"warp"} run return 0
execute if data storage pandamium.db.click_events:io selected.entry.data{action:"trusted_remove"} run return run function pandamium:triggers/player_info/print_inspection_menu/warp_trusted_remove_click_handler with storage pandamium.db.click_events:io selected.entry.data
execute if data storage pandamium.db.click_events:io selected.entry.data{action:"search"} run return run function pandamium:triggers/warp/players/search with storage pandamium.db.click_events:io selected.entry.data
execute if data storage pandamium.db.click_events:io selected.entry.data{action:"delete"} run return run function pandamium:triggers/warp/players/search_delete with storage pandamium.db.click_events:io selected.entry.data
execute if data storage pandamium.db.click_events:io selected.entry.data{action:"clear"} run return run function pandamium:triggers/warp/players/search with storage pandamium.db.click_events:io selected.entry.data
execute if data storage pandamium.db.click_events:io selected.entry.data{action:"add"} run return run function pandamium:triggers/warp/players/add with storage pandamium.db.click_events:io selected.entry.data
