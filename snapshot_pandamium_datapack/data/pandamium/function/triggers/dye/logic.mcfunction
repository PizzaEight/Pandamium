# Dynamic exit (mirrors triggers/options): -71 Close clears (typed opens), -72 Done returns
# to Supporter Features (supporter-dialog opens set dye.dialog_origin 1). First, so exits
# work regardless of restrictions/handlers below.
execute if score @s dye matches -71 run scoreboard players reset @s dye.dialog_origin
execute if score @s dye matches -71 run scoreboard players set @s font.dialog_active 0
execute if score @s dye matches -71 run return run dialog clear @s
execute if score @s dye matches -72 run scoreboard players reset @s dye.dialog_origin
execute if score @s dye matches -72 run scoreboard players set @s font.dialog_active 0
execute if score @s dye matches -72 run return run dialog show @s pandamium:supporter_features
# -73 preserve: confirmation-cancel rebuilds re-open the dialog without touching the origin
execute if score @s dye matches -73 run return run function pandamium:triggers/dye/dialog/build
execute if score @s dye matches 1000 run scoreboard players set @s font.from_supporter 1
execute if score @s dye matches 1000 run scoreboard players set @s dye.dialog_origin 1
execute if score @s dye matches 1000 run scoreboard players set @s dye 1
# Warning surface: derive dialog-vs-chat context from this dispatch before any restriction
# checks, so a stale font.dialog_active (left by an ESC-closed dialog) cannot flip warnings
# to the wrong surface. Supporter-dialog entries (font.from_supporter 1) are dialog-context;
# fresh typed opens and chat-menu codes are chat-context; dialog clicks keep the builder flag.
execute if score @s font.from_supporter matches 1 run scoreboard players set @s font.dialog_active 1
execute if score @s dye matches 1 unless score @s font.from_supporter matches 1 run scoreboard players set @s font.dialog_active 0
execute if score @s dye matches 2..3 run scoreboard players set @s font.dialog_active 0
execute if score @s dye matches 101 run scoreboard players set @s font.dialog_active 0
execute unless predicate pandamium:player/can_enable_custom_dye if score @s font.from_supporter matches 1 run return run function pandamium:triggers/font_dialog/supporter_notice {title:"Custom Dyes",desc:"Only Patreon supporters can choose a dynamic custom dye for leather armour!"}
execute unless predicate pandamium:player/can_enable_custom_dye run return run tellraw @s [{text:"[Dye]",color:"dark_red"},{text:" Only Patreon supporters can choose a dynamic custom dye for leather armour! You can check out our ",extra:[{text:"discord server",bold:true}," for more information on how to support us!"],color:"red",hover_event:{action:"show_text",value:[{text:"Click to join our ",color:"aqua"},{text:"Discord Server",bold:true}]},click_event:{action:"open_url",url:"http://discord.pandamium.eu"}},{text:"\n This command would let you decorate your leather armour with custom animated patterns, gradients, camoflague, and more!",color:"gray"}]
# menu: `trigger dye` / `set 1` opens the dialog (like item_font/sign_font); `set 2` keeps the chat menu
# and clears the dialog state so its clicks route through the chat handlers again.
execute if score @s dye matches 2..3 run scoreboard players set @s font.dialog_active 0
execute if score @s dye matches 1 run scoreboard players set @s font.dialog_mode 0
execute if score @s dye matches 1 unless score @s font.from_supporter matches 1 run scoreboard players set @s dye.dialog_origin 0
execute if score @s dye matches 1 run scoreboard players set @s font.dialog_grad_pick 0
execute if score @s dye matches 1 run scoreboard players reset @s font.gradient.left_colour
execute if score @s dye matches 1 run return run function pandamium:triggers/dye/dialog/build
execute if score @s dye matches 101 run return run function pandamium:triggers/dye/print_menu/gradients
execute if score @s dye matches 2.. run return run function pandamium:triggers/dye/print_menu/main
# While the dye dialog is open, dialog c`licks route through the dialog handler (it rebuilds on success;
# unknown scores fall through to the chat handlers below via its `return 0`).
execute if score @s font.dialog_active matches 1 run return run function pandamium:triggers/dye/dialog/handle
# toggle off/on via /trigger dye.toggle (sets dye.toggle scoreboard)
execute if score @s dye.toggle matches 1.. run scoreboard players set @s dye -403
execute if score @s dye.toggle matches 1.. run scoreboard players set @s dye.toggle 0
# toggle off/on
execute if score @s dye matches -403..-401 run return run function pandamium:triggers/dye/toggle
# choose type
scoreboard players set <chosen_type> variable 0
execute if score @s dye matches -99..-1 run scoreboard players operation <chosen_type> variable -= @s dye
execute if score @s dye matches -99..-1 if score <chosen_type> variable matches 4..5 unless score @s font.dialog_active matches 1 run return run tellraw @s [{text:"[Dye]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
execute if score <chosen_type> variable matches 1..5 run return run function pandamium:triggers/dye/change_type
# choose fixed colour
execute if score @s dye matches -399..-301 run return run function pandamium:triggers/dye/set_type/fixed
# choose gradient right colour
execute if score @s dye matches -299..-201 run return run function pandamium:triggers/dye/set_type/gradient
# choose gradient left colour
execute if score @s dye matches -199..-101 run scoreboard players set <colour> variable -100
execute if score @s dye matches -199..-101 run scoreboard players operation <colour> variable -= @s dye
execute if score @s dye matches -199..-101 run function pandamium:impl/font/get_colour
execute if score @s dye matches -199..-101 if score <valid_option> variable matches 0 unless score @s font.dialog_active matches 1 run return run tellraw @s [{text:"[Dye]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
execute if score @s dye matches -199..-101 run scoreboard players operation @s custom_dye.gradient.left_color_id = <colour> variable
execute if score @s dye matches -199..-101 unless score @s font.dialog_active matches 1 run return run tellraw @s [{text:"[Dye]",color:"dark_green"},{text:" Set left colour to ",color:"green",extra:[{storage:"pandamium:temp",nbt:"colour.name",interpret:true},"!"]}]
