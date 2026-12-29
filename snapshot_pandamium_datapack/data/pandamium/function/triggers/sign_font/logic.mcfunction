# Dynamic exit (mirrors triggers/options): -71 Close clears (typed opens), -72 Done returns
# to Supporter Features (supporter-dialog opens set sign_font.dialog_origin 1). First, so exits
# work regardless of restrictions/handlers below.
execute if score @s sign_font matches -71 run scoreboard players reset @s sign_font.dialog_origin
execute if score @s sign_font matches -71 run scoreboard players set @s font.dialog_active 0
execute if score @s sign_font matches -71 run return run dialog clear @s
execute if score @s sign_font matches -72 run scoreboard players reset @s sign_font.dialog_origin
execute if score @s sign_font matches -72 run scoreboard players set @s font.dialog_active 0
execute if score @s sign_font matches -72 run return run dialog show @s pandamium:supporter_features
# -73 preserve: confirmation-cancel rebuilds re-open the dialog without touching the origin
execute if score @s sign_font matches -73 run return run function pandamium:triggers/sign_font/dialog/build
execute if score @s sign_font matches 1000 run scoreboard players set @s font.from_supporter 1
execute if score @s sign_font matches 1000 run scoreboard players set @s sign_font.dialog_origin 1
execute if score @s sign_font matches 1000 run scoreboard players set @s sign_font 1
# Warning surface: derive dialog-vs-chat context from this dispatch before any restriction
# checks, so a stale font.dialog_active (left by an ESC-closed dialog) cannot flip warnings
# to the wrong surface. Supporter-dialog entries (font.from_supporter 1) are dialog-context;
# fresh typed opens and chat-menu codes are chat-context; dialog clicks keep the builder flag.
execute if score @s font.from_supporter matches 1 run scoreboard players set @s font.dialog_active 1
execute if score @s sign_font matches 1..11 unless score @s font.from_supporter matches 1 run scoreboard players set @s font.dialog_active 0
execute if score @s sign_font matches 12..16 run scoreboard players set @s font.dialog_active 1
execute if score @s sign_font matches 101..105 run scoreboard players set @s font.dialog_active 0
execute if score @s sign_font matches 200 run scoreboard players set @s font.dialog_active 0
# Supporter check: dialog warning when opened from the Supporter Features dialog, chat otherwise
execute unless predicate pandamium:player/min_gameplay_perms/supporter if score @s font.from_supporter matches 1 run return run function pandamium:triggers/font_dialog/supporter_notice {title:"Sign Font",desc:"This command would let you change the colours and fonts of lines of text on signs!"}
execute unless predicate pandamium:player/min_gameplay_perms/supporter run return run tellraw @s [{text:"[Sign Font]",color:"dark_red"},{storage:"pandamium:dictionary",nbt:"triggers.supporter_only_trigger",interpret:true},{text:"\n This command would let you change the colours and fonts of lines of text on signs!",color:"gray"}]

# Restrictions - check these first, show dialog warning if in dialog, chat warning if not
execute if score @s font.dialog_active matches 1 if entity @s[gamemode=spectator] run return run function pandamium:triggers/font_dialog/sign_warning {text:"You cannot use this trigger in spectator mode!",close_dialog:"pandamium:supporter_features"}
execute if entity @s[gamemode=spectator] run return run tellraw @s [{text:"[Sign Font]",color:"dark_red"},{text:" You cannot use this trigger in spectator mode!",color:"red"}]

# print menu
execute if score @s sign_font matches 1 run scoreboard players set @s font.dialog_mode 0
execute if score @s sign_font matches 1 unless score @s font.from_supporter matches 1 run scoreboard players set @s sign_font.dialog_origin 0
execute if score @s sign_font matches 1 run scoreboard players set @s font.dialog_grad_pick 0
execute if score @s sign_font matches 1 run scoreboard players set @s font.color_target 0
execute if score @s sign_font matches 1 run scoreboard players set @s sign_font.field 1
execute if score @s sign_font matches 1 run scoreboard players reset @s font.gradient.left_colour
execute if score @s sign_font matches 1 anchored eyes positioned ^ ^ ^ summon snowball run function pandamium:triggers/sign_font/dialog/check_target
execute if score @s sign_font matches 1 if score @s font.dialog_active matches 1 unless score <dialog.sign_found> variable matches 1 run return run dialog show @s {type:"minecraft:notice",title:"Sign Font",body:{type:"minecraft:plain_message",contents:"You are not looking at a sign!",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:show_dialog",dialog:"pandamium:supporter_features"}}}
execute if score @s sign_font matches 1 unless score @s font.dialog_active matches 1 unless score <dialog.sign_found> variable matches 1 run return run tellraw @s [{text:"[Sign Font]",color:"dark_red"},{text:" You are not looking at a sign!",color:"red"}]
execute if score @s sign_font matches 1 run return run function pandamium:triggers/sign_font/dialog/build
execute if score @s sign_font matches 2 run scoreboard players set @s font.dialog_active 0
execute if score @s sign_font matches 2 run scoreboard players set @s font.color_target 0
execute if score @s sign_font matches 2 run return run function pandamium:triggers/sign_font/print_menu/choose_lines
execute if score @s sign_font matches 200 run scoreboard players set @s font.dialog_active 0
execute if score @s sign_font matches 200 run scoreboard players set @s font.color_target 0
execute if score @s sign_font matches 200 run return run function pandamium:triggers/sign_font/print_menu/choose_lines
execute at @s if score @s sign_font matches -5031..-1001 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute at @s if score @s sign_font matches -9005..-9001 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute at @s if score @s sign_font matches -299..-101 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute at @s if score @s sign_font matches 12..16 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute if score @s sign_font matches -9001 run scoreboard players set @s font.dialog_mode 0
execute if score @s sign_font matches -9001 run scoreboard players set @s font.dialog_grad_pick 0
execute if score @s sign_font matches -9001 run scoreboard players reset @s font.gradient.left_colour
execute if score @s sign_font matches -9001 run return run function pandamium:triggers/sign_font/dialog/build
execute if score @s sign_font matches -9002 run scoreboard players set @s font.dialog_mode 1
execute if score @s sign_font matches -9002 run scoreboard players set @s font.dialog_grad_pick 0
execute if score @s sign_font matches -9002 run scoreboard players reset @s font.gradient.left_colour
execute if score @s sign_font matches -9002 run return run function pandamium:triggers/sign_font/dialog/build
execute if score @s sign_font matches -9003 run scoreboard players set @s font.color_target 0
execute if score @s sign_font matches -9003 run return run function pandamium:triggers/sign_font/dialog/build
execute if score @s sign_font matches -9004 run scoreboard players set @s font.color_target 1
execute if score @s sign_font matches -9004 run return run function pandamium:triggers/sign_font/dialog/build
execute if score @s sign_font matches -9005 if score @s font.dialog_active matches 1 run return run function pandamium:triggers/sign_font/dialog/clear_colors
# select line from the dialog
execute if score @s sign_font matches 12 run return run function pandamium:triggers/sign_font/dialog/select_field {field:1}
execute if score @s sign_font matches 13 run return run function pandamium:triggers/sign_font/dialog/select_field {field:2}
execute if score @s sign_font matches 14 run return run function pandamium:triggers/sign_font/dialog/select_field {field:3}
execute if score @s sign_font matches 15 run return run function pandamium:triggers/sign_font/dialog/select_field {field:4}
execute if score @s sign_font matches 16 run return run function pandamium:triggers/sign_font/dialog/select_field {field:5}
execute if score @s sign_font matches 7 run scoreboard players set @s sign_font.field 1
execute if score @s sign_font matches 7 run return run function pandamium:triggers/sign_font/print_menu/line_1
execute if score @s sign_font matches 8 run scoreboard players set @s sign_font.field 2
execute if score @s sign_font matches 8 run return run function pandamium:triggers/sign_font/print_menu/line_2
execute if score @s sign_font matches 9 run scoreboard players set @s sign_font.field 3
execute if score @s sign_font matches 9 run return run function pandamium:triggers/sign_font/print_menu/line_3
execute if score @s sign_font matches 10 run scoreboard players set @s sign_font.field 4
execute if score @s sign_font matches 10 run return run function pandamium:triggers/sign_font/print_menu/line_4
execute if score @s sign_font matches 11 run scoreboard players set @s sign_font.field 5
execute if score @s sign_font matches 11 run return run function pandamium:triggers/sign_font/print_menu/all_lines
# Keep the previous direct line selections working.
execute if score @s sign_font matches 3 run scoreboard players set @s sign_font.field 2
execute if score @s sign_font matches 3 run return run function pandamium:triggers/sign_font/print_menu/line_2
execute if score @s sign_font matches 4 run scoreboard players set @s sign_font.field 3
execute if score @s sign_font matches 4 run return run function pandamium:triggers/sign_font/print_menu/line_3
execute if score @s sign_font matches 5 run scoreboard players set @s sign_font.field 4
execute if score @s sign_font matches 5 run return run function pandamium:triggers/sign_font/print_menu/line_4
execute if score @s sign_font matches 6 run scoreboard players set @s sign_font.field 5
execute if score @s sign_font matches 6 run return run function pandamium:triggers/sign_font/print_menu/all_lines
execute if score @s sign_font matches 101 run return run function pandamium:triggers/sign_font/print_menu/gradients {section:1,line_name:"Line 1"}
execute if score @s sign_font matches 102 run return run function pandamium:triggers/sign_font/print_menu/gradients {section:2,line_name:"Line 2"}
execute if score @s sign_font matches 103 run return run function pandamium:triggers/sign_font/print_menu/gradients {section:3,line_name:"Line 3"}
execute if score @s sign_font matches 104 run return run function pandamium:triggers/sign_font/print_menu/gradients {section:4,line_name:"Line 4"}
execute if score @s sign_font matches 105 run return run function pandamium:triggers/sign_font/print_menu/gradients {section:5,line_name:"All Lines"}
# enter gradient colour
# Re-read the base text from the sign THIS player is looking at (per-player) before any
# colour/gradient write-back, so another player's dialog build can't bleed into this edit.
execute if score @s sign_font matches -299..-101 if score @s font.dialog_active matches 1 run function pandamium:triggers/sign_font/dialog/read_preview
# gradient END colour (right colour): apply the gradient to the selected sign line, then write it back.
execute if score @s sign_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run scoreboard players set <colour> variable -200
execute if score @s sign_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run scoreboard players operation <colour> variable -= @s sign_font
execute if score @s sign_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run function pandamium:impl/font/get_colour
execute if score @s sign_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run data modify storage pandamium:text result set from storage pandamium:temp sign_font.preview_text
execute if score @s sign_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 if data storage pandamium:temp sign_font.preview_text{text:"(this line is empty)",italic:true,color:"dark_gray"} run data modify storage pandamium:text result set value {text:""}
execute if score @s sign_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run scoreboard players set <returned> variable 0
execute if score @s sign_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run function pandamium:impl/font/apply_style/gradient_colour
# Impl warning (no left colour / string too short|long) already replaced the dialog with a notice: stop before the write-back rebuild would overwrite it.
execute if score @s sign_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 if score <returned> variable matches 1 run return 0
execute if score @s sign_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run data modify storage pandamium:temp sign_font.preview_text set from storage pandamium:text result
# Reset the gradient pick state BEFORE write_line_back: it rebuilds the dialog internally, so the rebuild must see the clean state.
execute if score @s sign_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run scoreboard players reset @s font.gradient.left_colour
execute if score @s sign_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run scoreboard players set @s font.dialog_grad_pick 0
execute if score @s sign_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run function pandamium:triggers/sign_font/dialog/write_line_back
execute if score @s sign_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run return 0
# gradient START colour (left colour): remember it, then switch to end-colour picking.
execute if score @s sign_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run function pandamium:impl/font/custom_styles/gradient/enter_left_colour
execute if score @s sign_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run scoreboard players set @s font.dialog_grad_pick 1
execute if score @s sign_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run return run function pandamium:triggers/sign_font/dialog/build
# single colour: apply the solid colour to the selected sign line (text or shadow), then write it back.
execute if score @s sign_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run scoreboard players set <colour> variable -100
execute if score @s sign_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run scoreboard players operation <colour> variable -= @s sign_font
execute if score @s sign_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run function pandamium:impl/font/get_colour
execute if score @s sign_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run data modify storage pandamium:text result set from storage pandamium:temp sign_font.preview_text
execute if score @s sign_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 if data storage pandamium:temp sign_font.preview_text{text:"(this line is empty)",italic:true,color:"dark_gray"} run data modify storage pandamium:text result set value {text:""}
execute if score @s sign_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run function pandamium:impl/font/apply_style/solid_color
execute if score @s sign_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run data modify storage pandamium:temp sign_font.preview_text set from storage pandamium:text result
execute if score @s sign_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run function pandamium:triggers/sign_font/dialog/write_line_back
execute if score @s sign_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run return 0
# non-dialog colour pick (print menu)
execute if score @s sign_font matches -199..-101 run scoreboard players set <left_colour_id> variable -100
execute if score @s sign_font matches -199..-101 run scoreboard players operation <left_colour_id> variable -= @s sign_font
execute if score @s sign_font matches -199..-101 run function pandamium:impl/font/custom_styles/gradient/enter_left_colour
execute if score @s sign_font matches -199..-101 run return 0
# non-dialog gradient END colour (print menu): remap to the chat style code
# -(field*1000 + 200+index) and reuse the raycast apply flow (which routes its own
# warnings by surface); field defaults to Line 1 when no line was picked in chat.
# Reaching here means the dialog END block above did not handle it (it returns), so this
# is chat context even if a stale font.dialog_active=1 survived an ESC-closed dialog:
# force chat surface so downstream warnings/feedback stay in chat. NOTE: build the code
# with #1000/#-1 constants - a '#-1000 constant' fake player does not exist and the
# *= operation would silently fail, leaving a bogus code that failed line validation.
scoreboard players set <gradient_end> variable 0
execute if score @s sign_font matches -299..-201 run scoreboard players set <gradient_end> variable 1
execute if score <gradient_end> variable matches 1 run scoreboard players set @s font.dialog_active 0
execute if score <gradient_end> variable matches 1 unless score @s sign_font.field matches 1..5 run scoreboard players set @s sign_font.field 1
execute if score <gradient_end> variable matches 1 run scoreboard players set <style> variable 0
execute if score <gradient_end> variable matches 1 run scoreboard players operation <style> variable -= @s sign_font
execute if score <gradient_end> variable matches 1 run scoreboard players set <code> variable 0
execute if score <gradient_end> variable matches 1 run scoreboard players operation <code> variable = @s sign_font.field
execute if score <gradient_end> variable matches 1 run scoreboard players operation <code> variable *= #1000 constant
execute if score <gradient_end> variable matches 1 run scoreboard players operation <code> variable += <style> variable
execute if score <gradient_end> variable matches 1 run scoreboard players operation <code> variable *= #-1 constant
execute if score <gradient_end> variable matches 1 run scoreboard players operation @s sign_font = <code> variable
execute if score <gradient_end> variable matches 1 anchored eyes positioned ^ ^ ^ summon snowball run function pandamium:triggers/sign_font/as_raycast
execute if score <gradient_end> variable matches 1 unless score <returned> variable matches 1 run scoreboard players reset @s font.gradient.left_colour
execute if score <gradient_end> variable matches 1 run return 0
# raycast
execute if score @s sign_font matches -5999..-1001 anchored eyes positioned ^ ^ ^ summon snowball run return run function pandamium:triggers/sign_font/as_raycast
# invalid option: always chat warning
tellraw @s [{text:"[Sign Font]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
