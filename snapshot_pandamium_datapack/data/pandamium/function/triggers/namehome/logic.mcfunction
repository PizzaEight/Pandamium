#> Routes `namehome` scores for the name editor (mirrors warp's score map).
# Score map: -2/-3=editor rebuild, -30=fresh enter, -7=remove last segment,
# -9=clear last line styles+color, -10..-13=style toggle on last line,
# -14/-15=color mode (single/gradient), -16=rainbow on last line,
# -100..-143=color/gradient picks (single: solid; gradient: first stages, second applies).
# Positive scores and -1 are legacy/unused; -1 previously meant "add line".
execute store success score <surface> variable if score @s dialog_surface matches 1

# editor rebuild / fresh enter
execute if score @s namehome matches -2 run return run function pandamium:triggers/namehome/edit/show
execute if score @s namehome matches -3 run return run function pandamium:triggers/namehome/edit/show
execute if score @s namehome matches -30 run return run function pandamium:triggers/namehome/edit/enter
# remove last segment
execute if score @s namehome matches -7 run return run function pandamium:triggers/namehome/edit/remove_last
# styles
execute at @s if score @s namehome matches -1031..-1001 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute at @s if score @s namehome matches -144..-9 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute if score @s namehome matches -13..-10 run return run function pandamium:triggers/namehome/edit/apply_style
execute if score @s namehome matches -9 run return run function pandamium:triggers/namehome/edit/cancel
execute if score @s namehome matches -14 run return run function pandamium:triggers/namehome/edit/set_color_mode
execute if score @s namehome matches -15 run return run function pandamium:triggers/namehome/edit/set_color_mode
execute if score @s namehome matches -16 run return run function pandamium:triggers/namehome/edit/apply_rainbow
execute if score @s namehome matches -143..-100 run return run function pandamium:triggers/namehome/edit/apply_color
# legacy: -1 was "add line" in an earlier iteration; treat as rebuild
execute if score @s namehome matches -1 run return run function pandamium:triggers/namehome/edit/show
# anything else: invalid
execute if score <surface> variable matches 1 run return run dialog show @s {type:"minecraft:notice",title:"Homes",body:{type:"minecraft:plain_message",contents:"That is not a valid option!",width:400},action:{label:{translate:"gui.done"},action:{type:"run_command",command:"trigger homes set 1"}}}
tellraw @s [{text:"[Homes]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
