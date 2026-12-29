# Routes `warp` scores to menus, editing, and teleport actions.
# Score map: 1=menu, 31=player warps menu, -1=create, 2/-2/-67=edit, -3=name rebuild, -30=name fresh enter,
# -4=players, -5=own teleport (via /trigger warp: shows feedback), -25=own teleport via dialog (silent),
# -6=description rebuild, -60=description fresh enter,
# -7/-8=remove last text, -9=clear last line styles+color, -10..-13=style toggle on last line,
# -14/-15=color mode (single/gradient), -16=rainbow on last line,
# -100..-144=color/gradient picks (single: solid; gradient: first stages, second applies to last line),
# -70=delete, -69=reset location, -68=reset name, -66=reset description, -3000000..=remove player, -100000..=teleport,
# -17=staff open warp menu for target's warp (encoded: 17000000+owner id), -18=staff show target's trusted players (encoded: 18000000+owner id),
# -19=staff show target's warp info details (encoded: 19000000+owner id), staff remove trusted from target's warp (encoded: -19000000-owner id),
# staff teleport to target's warp (encoded: 21000000+owner id), staff delete target's warp (encoded: 22000000+owner id),
# 2000000..=dynamic warp trigger (2000000 + owner id)
execute if score @s jailed matches 1.. run return run tellraw @s [{text:"[Warp] ",color:"dark_red"},{text:"You cannot use this trigger in jail!",color:"red"}]
execute if score @s warp matches 1 run return run function pandamium:triggers/warp/teleport/owner
execute if score @s warp matches 31 run return run function pandamium:triggers/warp/print_menu/players
execute if score @s warp matches -1 run return run function pandamium:triggers/warp/edit/create
execute if score @s warp matches 2 run return run function pandamium:triggers/warp/edit/show
execute if score @s warp matches -2 run return run function pandamium:triggers/warp/edit/show
execute if score @s warp matches -3 run return run function pandamium:triggers/warp/name/show
execute if score @s warp matches -30 run return run function pandamium:triggers/warp/name/enter
execute at @s if score @s warp matches -2146999999..-2146000001 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute if score @s warp matches -2146999999..-2146000001 run return run function pandamium:triggers/warp/players/click_events/main
execute if score @s warp matches -4 run return run function pandamium:triggers/warp/players/show
execute if score @s warp matches -5 run return run function pandamium:triggers/warp/teleport/owner
execute if score @s warp matches -25 run return run function pandamium:triggers/warp/teleport/owner
execute if score @s warp matches -6 run return run function pandamium:triggers/warp/description/show
execute if score @s warp matches -60 run return run function pandamium:triggers/warp/description/enter
execute if score @s warp matches -7 run return run function pandamium:triggers/warp/name/remove_last
execute if score @s warp matches -8 run return run function pandamium:triggers/warp/description/remove_last
execute at @s if score @s warp matches -144..-9 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute if score @s warp matches -12..-10 run return run function pandamium:triggers/warp/style/apply_style
execute if score @s warp matches -13 run return run function pandamium:triggers/warp/style/apply_style
execute if score @s warp matches -14 run return run function pandamium:triggers/warp/style/set_color_mode
execute if score @s warp matches -15 run return run function pandamium:triggers/warp/style/set_color_mode
execute if score @s warp matches -16 run return run function pandamium:triggers/warp/style/apply_rainbow
execute if score @s warp matches -9 run return run function pandamium:triggers/warp/style/cancel
execute if score @s warp matches -144..-100 run return run function pandamium:triggers/warp/style/apply_color
# staff: open warp menu for target player's warp (from player_info inspection menu) - encoded: 17000000+owner id
execute if score @s warp matches 17000000..17999999 run return run function pandamium:triggers/player_info/print_inspection_menu/warp_menu_target
# staff: show warp info for target player's warp (from player_info inspection menu) - encoded: 18000000+owner id
execute if score @s warp matches 18000000..18999999 run return run function pandamium:triggers/player_info/print_inspection_menu/warp_trusted_with_target
# staff: show warp info details for target player's warp (from player_info inspection menu) - encoded: 19000000+owner id
execute if score @s warp matches 19000000..19999999 run return run function pandamium:triggers/player_info/print_inspection_menu/warp_info_target
# staff: teleport to target player's warp (from warp menu dialog) - encoded: 21000000+owner id
execute if score @s warp matches 21000000..21999999 run return run function pandamium:triggers/player_info/print_inspection_menu/warp_teleport_to_target
# staff: delete target player's warp (from warp menu dialog) - encoded: 22000000+owner id
execute if score @s warp matches 22000000..22999999 run return run function pandamium:triggers/player_info/print_inspection_menu/warp_delete_target
execute if score @s warp matches -70 run return run function pandamium:triggers/warp/edit/delete
execute if score @s warp matches -69 run return run function pandamium:triggers/warp/edit/reset_location
execute if score @s warp matches -68 run return run function pandamium:triggers/warp/edit/reset_name
execute if score @s warp matches -66 run return run function pandamium:triggers/warp/description/reset
execute if score @s warp matches -67 run return run function pandamium:triggers/warp/edit/show
# staff: remove trusted player from target's warp (from player_info inspection menu) - encoded: -19000000-owner id
execute if score @s warp matches -19999999..-19000000 run return run function pandamium:triggers/player_info/print_inspection_menu/warp_remove_trusted_from_target
execute if score @s warp matches ..-3000000 run return run function pandamium:triggers/warp/players/remove
execute if score @s warp matches ..-100000 run return run function pandamium:triggers/warp/teleport/main
# dynamic warp trigger shortcuts (/trigger warp.<name> -> 2000000 + owner id)
execute if score @s warp matches 2000000.. run return run function pandamium:triggers/warp/teleport/dynamic
