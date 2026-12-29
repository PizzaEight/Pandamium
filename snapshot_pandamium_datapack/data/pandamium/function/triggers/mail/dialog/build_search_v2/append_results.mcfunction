# Adds up to ten clickable username results to the dialog.
execute if score <mail.search_index> variable matches 10.. run return 0
execute unless data storage pandamium:temp results[0] run return 0
execute if score <mail.search_index> variable matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:", ",color:"gray"}
data modify storage pandamium:temp warp_search.search set from storage pandamium:templates macro.search.search
data modify storage pandamium:temp warp_search.username set from storage pandamium:temp results[0]
function pandamium:triggers/mail/dialog/build_search_v2/append_result with storage pandamium:temp warp_search
data remove storage pandamium:temp results[0]
scoreboard players add <mail.search_index> variable 1
function pandamium:triggers/mail/dialog/build_search_v2/append_results with storage pandamium:templates macro.search
