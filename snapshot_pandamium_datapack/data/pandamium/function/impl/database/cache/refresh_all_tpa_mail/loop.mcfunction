#> Processes the online player at $(index): cycles their tpa & mail objectives, then recurses.
#> Arguments: index
$execute unless data storage pandamium:cache online_players[$(index)] run return 0
$function pandamium:impl/database/cache/refresh_all_tpa_mail/cycle_one with storage pandamium:cache online_players[$(index)]
scoreboard players set <tpa_mail_refresh.next> variable 0
$scoreboard players set <tpa_mail_refresh.next> variable $(index)
scoreboard players add <tpa_mail_refresh.next> variable 1
execute store result storage pandamium:temp tpa_mail_refresh.index int 1 run scoreboard players get <tpa_mail_refresh.next> variable
function pandamium:impl/database/cache/refresh_all_tpa_mail/loop with storage pandamium:temp tpa_mail_refresh