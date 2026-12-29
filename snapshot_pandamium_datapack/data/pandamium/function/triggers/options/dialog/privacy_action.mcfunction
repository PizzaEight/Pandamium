#> Applies a Privacy dialog action, then rebuilds the dialog so its state label is current.
execute if score @s options matches -100301 run scoreboard players add @s disable_tpa_requests 1
execute if score @s options matches -100301 unless score @s disable_tpa_requests matches 1..2 run scoreboard players reset @s disable_tpa_requests
execute if score @s options matches -100302 run scoreboard players add @s optn.disable_receiving_mail 1
execute if score @s options matches -100302 unless score @s optn.disable_receiving_mail matches 1..2 run scoreboard players reset @s optn.disable_receiving_mail
execute if score @s options matches -100303 store success score @s hide_coordinates unless score @s hide_coordinates matches 1
execute if score @s options matches -100303 run scoreboard players reset @s[scores={hide_coordinates=0}] hide_coordinates
execute if score @s options matches -100304 store success score @s hide_trophy_suffix unless score @s hide_trophy_suffix matches 1
execute if score @s options matches -100304 run scoreboard players reset @s[scores={hide_trophy_suffix=0}] hide_trophy_suffix
execute if score @s options matches -100304 run function pandamium:player/teams/update_suffix
execute if score @s options matches -100305 store success score @s hide_voting_announcements unless score @s hide_voting_announcements matches 1
execute if score @s options matches -100305 run scoreboard players reset @s[scores={hide_voting_announcements=0}] hide_voting_announcements
execute if score @s options matches -100306 unless predicate pandamium:player/can_display_supporter_rank run return run function pandamium:triggers/options/dialog/privacy
execute if score @s options matches -100306 store success score @s disable_donator_prefix unless score @s disable_donator_prefix matches 1
execute if score @s options matches -100306 run scoreboard players reset @s[scores={disable_donator_prefix=0}] disable_donator_prefix
execute if score @s options matches -100306 run function pandamium:player/teams/update_base
function pandamium:triggers/options/dialog/privacy
