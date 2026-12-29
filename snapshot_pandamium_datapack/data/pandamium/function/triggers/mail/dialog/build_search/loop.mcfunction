data modify storage pandamium:temp mail__result.username set from storage pandamium:temp results[0].value
function pandamium:triggers/mail/dialog/build_search/append_result with storage pandamium:temp mail__result
data remove storage pandamium:temp results[0]
scoreboard players add <search.loop> variable 1
execute if score <search.loop> variable matches ..9 if data storage pandamium:temp results[0] run function pandamium:triggers/mail/dialog/build_search/loop
