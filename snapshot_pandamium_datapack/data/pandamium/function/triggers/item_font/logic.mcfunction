# Dynamic exit (mirrors triggers/options): -71 Close clears (typed opens), -72 Done returns
# to Supporter Features (supporter-dialog opens set item_font.dialog_origin 1). First, so exits
# work regardless of restrictions/handlers below.
execute if score @s item_font matches -71 run scoreboard players reset @s item_font.dialog_origin
execute if score @s item_font matches -71 run scoreboard players set @s font.dialog_active 0
execute if score @s item_font matches -71 run return run dialog clear @s
execute if score @s item_font matches -72 run scoreboard players reset @s item_font.dialog_origin
execute if score @s item_font matches -72 run scoreboard players set @s font.dialog_active 0
execute if score @s item_font matches -72 run return run dialog show @s pandamium:supporter_features
# -73 preserve: confirmation-cancel rebuilds re-open the dialog without touching the origin
execute if score @s item_font matches -73 run return run function pandamium:triggers/item_font/dialog/build
execute if score @s item_font matches 1000 run scoreboard players set @s font.from_supporter 1
execute if score @s item_font matches 1000 run scoreboard players set @s item_font.dialog_origin 1
execute if score @s item_font matches 1000 run scoreboard players set @s item_font 1
# Warning surface: derive dialog-vs-chat context from this dispatch before any restriction
# checks, so a stale font.dialog_active (left by an ESC-closed dialog) cannot flip warnings
# to the wrong surface. Supporter-dialog entries (font.from_supporter 1) are dialog-context;
# fresh typed opens and chat-menu codes are chat-context; dialog clicks keep the builder flag.
execute if score @s font.from_supporter matches 1 run scoreboard players set @s font.dialog_active 1
execute if score @s item_font matches 1..2 unless score @s font.from_supporter matches 1 run scoreboard players set @s font.dialog_active 0
execute if score @s item_font matches 101 run scoreboard players set @s font.dialog_active 0
execute if score @s item_font matches 200 run scoreboard players set @s font.dialog_active 0
# Supporter check: dialog warning when opened from the Supporter Features dialog, chat otherwise
execute unless predicate pandamium:player/min_gameplay_perms/supporter if score @s font.from_supporter matches 1 run return run function pandamium:triggers/font_dialog/supporter_notice {title:"Item Font",desc:"This command would let you change the colours and fonts of your items!"}
execute unless predicate pandamium:player/min_gameplay_perms/supporter run return run tellraw @s [{text:"[Item Font]",color:"dark_red"},{storage:"pandamium:dictionary",nbt:"triggers.supporter_only_trigger",interpret:true},{text:"\n This command would let you change the colours and fonts of your items!",color:"gray"}]

# Restrictions - check these first, show dialog warning if in dialog, chat warning if not
execute if score @s font.dialog_active matches 1 if score @s jailed matches 1.. run return run dialog show @s {type:"minecraft:notice",title:"Item Font",body:{type:"minecraft:plain_message",contents:"You cannot use this trigger in jail!",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:show_dialog",dialog:"pandamium:supporter_features"}}}
execute if score @s jailed matches 1.. run return run tellraw @s [{text:"[Item Font]",color:"dark_red"},{text:" You cannot use this trigger in jail!",color:"red"}]
execute if score @s font.dialog_active matches 1 if entity @s[gamemode=spectator] run return run dialog show @s {type:"minecraft:notice",title:"Item Font",body:{type:"minecraft:plain_message",contents:"You cannot use this trigger in spectator mode!",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:show_dialog",dialog:"pandamium:supporter_features"}}}
execute if entity @s[gamemode=spectator] run return run tellraw @s [{text:"[Item Font]",color:"dark_red"},{text:" You cannot use this trigger in spectator mode!",color:"red"}]

# menus
execute if score @s item_font matches 1 run scoreboard players set @s font.dialog_mode 0
execute if score @s item_font matches 1 unless score @s font.from_supporter matches 1 run scoreboard players set @s item_font.dialog_origin 0
execute if score @s item_font matches 1 run scoreboard players set @s font.dialog_grad_pick 0
execute if score @s item_font matches 1 run scoreboard players set @s font.color_target 0
execute if score @s item_font matches 1 run scoreboard players set @s item_font.field 0
execute if score @s item_font matches 1 run scoreboard players reset @s font.gradient.left_colour
execute if score @s item_font matches 1 if score @s font.dialog_active matches 1 unless items entity @s weapon.* * run return run dialog show @s {type:"minecraft:notice",title:"Item Font",body:{type:"minecraft:plain_message",contents:"You are not holding an item!",width:400},action:{label:{translate:"gui.done"},action:{type:"minecraft:show_dialog",dialog:"pandamium:supporter_features"}}}
execute if score @s item_font matches 1 unless score @s font.dialog_active matches 1 unless items entity @s weapon.* * run return run tellraw @s [{text:"[Item Font]",color:"dark_red"},{text:" You are not holding an item!",color:"red"}]
execute if score @s item_font matches 1 run return run function pandamium:triggers/item_font/dialog/build
execute if score @s item_font matches 2 run scoreboard players set @s font.dialog_active 0
execute if score @s item_font matches 2 run scoreboard players set @s font.color_target 0
execute if score @s item_font matches 2 run return run function pandamium:triggers/item_font/print_menu/normal
execute if score @s item_font matches 200 run scoreboard players set @s font.dialog_active 0
execute if score @s item_font matches 200 run scoreboard players set @s font.color_target 0
execute if score @s item_font matches 200 run return run function pandamium:triggers/item_font/print_menu/normal
execute at @s if score @s item_font matches -1031..-1001 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute at @s if score @s item_font matches -9005..-9001 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute at @s if score @s item_font matches -299..-101 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute at @s if score @s item_font matches 11..15 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute if score @s item_font matches -9001 run scoreboard players set @s font.dialog_mode 0
execute if score @s item_font matches -9001 run scoreboard players set @s font.dialog_grad_pick 0
execute if score @s item_font matches -9001 run scoreboard players reset @s font.gradient.left_colour
execute if score @s item_font matches -9001 run return run function pandamium:triggers/item_font/dialog/build
execute if score @s item_font matches -9002 run scoreboard players set @s font.dialog_mode 1
execute if score @s item_font matches -9002 run scoreboard players set @s font.dialog_grad_pick 0
execute if score @s item_font matches -9002 run scoreboard players reset @s font.gradient.left_colour
execute if score @s item_font matches -9002 run return run function pandamium:triggers/item_font/dialog/build
execute if score @s item_font matches -9003 run scoreboard players set @s font.color_target 0
execute if score @s item_font matches -9003 run return run function pandamium:triggers/item_font/dialog/build
execute if score @s item_font matches -9004 run scoreboard players set @s font.color_target 1
execute if score @s item_font matches -9004 run return run function pandamium:triggers/item_font/dialog/build
execute if score @s item_font matches -9005 if score @s font.dialog_active matches 1 run return run function pandamium:triggers/item_font/dialog/clear_colors
# select line from the dialog
execute if score @s item_font matches 11 run return run function pandamium:triggers/item_font/dialog/select_field {field:0}
execute if score @s item_font matches 12 run return run function pandamium:triggers/item_font/dialog/select_field {field:1}
execute if score @s item_font matches 13 run return run function pandamium:triggers/item_font/dialog/select_field {field:2}
execute if score @s item_font matches 14 run return run function pandamium:triggers/item_font/dialog/select_field {field:3}
execute if score @s item_font matches 15 run return run function pandamium:triggers/item_font/dialog/select_field {field:4}
execute if score @s item_font matches 101 run return run function pandamium:triggers/item_font/print_menu/gradients
# modify lore
execute if score @s item_font matches -4..-1 run return run function pandamium:triggers/item_font/modify_lore/main
# select gradient color
# Refuse colour/gradient changes when the selected item text does not exist yet; the placeholder (or stale data) must never be written onto the item.
execute if score @s item_font matches -299..-101 if score @s font.dialog_active matches 1 unless items entity @s weapon.* * run return run function pandamium:triggers/font_dialog/item_warning {text:"You are not holding an item!",close_dialog:"pandamium:triggers/item_font/*"}
execute if score @s item_font matches -299..-101 if score @s font.dialog_active matches 1 if score @s item_font.field matches 0..4 run scoreboard players set <has_name> variable 0
execute if score @s item_font matches -299..-101 if score @s font.dialog_active matches 1 if score @s item_font.field matches 0..4 store success score <has_name> variable if items entity @s weapon.mainhand *[custom_name]
execute if score @s item_font matches -299..-101 if score @s font.dialog_active matches 1 if score @s item_font.field matches 0..4 unless items entity @s weapon.mainhand * store success score <has_name> variable if items entity @s weapon.offhand *[custom_name]
execute if score @s item_font matches -299..-101 if score @s font.dialog_active matches 1 if score @s item_font.field matches 0..4 unless score <has_name> variable matches 1 run return run function pandamium:triggers/font_dialog/item_warning {text:"You can't apply colours to an item with no custom name!"}
# Guidebook / protected items may not be edited at all: block the dialog colour/gradient pick before write-back.
execute if score @s item_font matches -299..-101 if score @s font.dialog_active matches 1 run function pandamium:triggers/item_font/dialog/guidebook_guard
execute if score @s item_font matches -299..-101 if score @s font.dialog_active matches 1 if score <font_guidebook_blocked> variable matches 1 run return 0
# Re-read the base text from THIS player's held item (per-player) before any colour/gradient
# write-back, so another player's dialog build (same shared temp) can't bleed into this edit.
execute if score @s item_font matches -299..-101 if score @s font.dialog_active matches 1 run function pandamium:triggers/item_font/dialog/read_preview
# gradient END colour (right colour): apply the gradient to the selected line, then write it back to the item.
execute if score @s item_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run function pandamium:triggers/item_font/dialog/read_preview
execute if score @s item_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run scoreboard players set <colour> variable -200
execute if score @s item_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run scoreboard players operation <colour> variable -= @s item_font
execute if score @s item_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run function pandamium:impl/font/get_colour
execute if score @s item_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run data modify storage pandamium:text result set from storage pandamium:temp item_font.preview_text
execute if score @s item_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run scoreboard players set <returned> variable 0
execute if score @s item_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run function pandamium:impl/font/apply_style/gradient_colour
# Impl warning (no left colour / string too short|long) already replaced the dialog with a notice: stop before the write-back rebuild would overwrite it.
execute if score @s item_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 if score <returned> variable matches 1 run return 0
execute if score @s item_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run data modify storage pandamium:temp item_font.preview_text set from storage pandamium:text result
execute if score @s item_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run function pandamium:triggers/item_font/dialog/write_line_back
execute if score @s item_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run scoreboard players reset @s font.gradient.left_colour
execute if score @s item_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run scoreboard players set @s font.dialog_grad_pick 0
execute if score @s item_font matches -299..-201 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run return run function pandamium:triggers/item_font/dialog/build
# gradient START colour (left colour): remember it, then switch to end-colour picking.
execute if score @s item_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run function pandamium:triggers/item_font/input_left_color/main
execute if score @s item_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run scoreboard players set @s font.dialog_grad_pick 1
execute if score @s item_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 1 run return run function pandamium:triggers/item_font/dialog/build
# single colour: apply the solid colour to the selected line (text or shadow), then write it back to the item.
execute if score @s item_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run function pandamium:triggers/item_font/dialog/read_preview
execute if score @s item_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run scoreboard players set <colour> variable -100
execute if score @s item_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run scoreboard players operation <colour> variable -= @s item_font
execute if score @s item_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run function pandamium:impl/font/get_colour
execute if score @s item_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run data modify storage pandamium:text result set from storage pandamium:temp item_font.preview_text
execute if score @s item_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run function pandamium:impl/font/apply_style/solid_color
execute if score @s item_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run data modify storage pandamium:temp item_font.preview_text set from storage pandamium:text result
execute if score @s item_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run function pandamium:triggers/item_font/dialog/write_line_back
execute if score @s item_font matches -199..-101 if score @s font.dialog_active matches 1 if score @s font.dialog_mode matches 0 run return run function pandamium:triggers/item_font/dialog/build
# apply style to the selected line: dialog + lore line selected -> the lore line; otherwise -> the item name
execute if score @s item_font matches -1999..-1001 if score @s font.dialog_active matches 1 if score @s item_font.field matches 1..4 run return run function pandamium:triggers/item_font/dialog/apply_style_lore
execute if score @s item_font matches -1999..-1001 run return run function pandamium:triggers/item_font/modify_name/main
# non-dialog colour pick (print menu)
execute if score @s item_font matches -199..-101 run return run function pandamium:triggers/item_font/input_left_color/main
# non-dialog gradient END colour (print menu): remap -299..-201 to the style code modify_name
# expects (-1201..-1299 -> style 201..299) and reuse its guarded write-back + chat feedback.
# Reaching here means the dialog END block above did not handle it (it returns), so this is
# chat context even if a stale font.dialog_active=1 survived an ESC-closed dialog (dialog
# END requires dialog_mode=1; a stale dialog_mode=0 would otherwise skip both blocks and
# fall through to the invalid-option warning): force chat surface before the remap.
execute if score @s item_font matches -299..-201 run scoreboard players set @s font.dialog_active 0
execute if score @s item_font matches -299..-201 run scoreboard players remove @s item_font 1000
execute if score @s item_font matches -1299..-1201 run function pandamium:triggers/item_font/modify_name/main
execute if score @s item_font matches -1299..-1201 unless score <returned> variable matches 1 run scoreboard players reset @s font.gradient.left_colour
execute if score @s item_font matches -1299..-1201 run return 0

# else - invalid option: always chat warning
tellraw @s [{text:"[Item Font]",color:"dark_red"},{text:" That is not a valid option",color:"red"}]