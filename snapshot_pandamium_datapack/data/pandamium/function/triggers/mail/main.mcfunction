scoreboard players reset @s mail
scoreboard players enable @s mail
return run tellraw @s [{text:"[Mail]",color:"dark_red"},{text:" mail is not working currently, it will be fixed soon, thank you for your understanding :)",color:"red"}]
function pandamium:utils/get/username
scoreboard players operation <id> variable = @s id
tellraw @a[scores={send_extra_debug_info=1..},predicate=!pandamium:matches_id] [{color:"gray",italic:true,text:"["},{color:"gray",storage:"pandamium:temp",nbt:"username",interpret:true},": mail ",{score:{name:"@s",objective:"mail"}},"]"]
function pandamium:utils/triggers/disable_player_suffixes
tag @s add source
scoreboard players set @s mail_data.dialog_handled 0
execute store result score <restricted> variable run function pandamium:utils/triggers/check_forced_restriction {trigger:"mail",name:"Mail"}
# Route Inbox and Search Offline Players explicitly so these text links reopen their dialogs
# even if a stale dialog_active score would otherwise interrupt the menu transition.
# These bypass dialog/handle, so play the UI button click sound for them here.
execute at @s if score <restricted> variable matches 0 if score @s mail matches -2 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute at @s if score <restricted> variable matches 0 if score @s mail matches -21 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute if score <restricted> variable matches 0 if score @s mail matches -2 run scoreboard players set @s font.dialog_active 1
execute if score <restricted> variable matches 0 if score @s mail matches -2 run scoreboard players reset @s mail_data.mail_page
execute if score <restricted> variable matches 0 if score @s mail matches -2 run scoreboard players set @s mail_data.last_list_type 0
execute if score <restricted> variable matches 0 if score @s mail matches -2 run scoreboard players set @s mail_data.dialog_handled 1
execute if score <restricted> variable matches 0 if score @s mail matches -2 run function pandamium:triggers/mail/dialog/build_list {type:"inbox",self:1}
execute if score <restricted> variable matches 0 if score @s mail matches -21 run scoreboard players set @s font.dialog_active 1
execute if score <restricted> variable matches 0 if score @s mail matches -21 run scoreboard players set @s mail_data.dialog_handled 1
execute if score <restricted> variable matches 0 if score @s mail matches -21 run function pandamium:triggers/mail/dialog/build_search_v2 {search:""}
# Menu-list entry routes (-61..-70): record where Mail was opened from in
# mail_data.dialog_origin (mirrors options.dialog_origin), then open the main mail
# dialog. build_main stamps the matching dynamic Done exit (-72..-81) from it.
# 1=pandamium:options, 2=help/all_menus, 3=quick_actions, 4..9=quick_actions/aggressive|brown|lazy|playful|weak|worried, 10=guide/options
execute if score <restricted> variable matches 0 if score @s mail matches -61 run scoreboard players set @s mail_data.dialog_origin 1
execute if score <restricted> variable matches 0 if score @s mail matches -61 run scoreboard players set @s mail_data.dialog_handled 1
execute if score <restricted> variable matches 0 if score @s mail matches -61 run function pandamium:triggers/mail/dialog/build_main
execute if score <restricted> variable matches 0 if score @s mail matches -62 run scoreboard players set @s mail_data.dialog_origin 2
execute if score <restricted> variable matches 0 if score @s mail matches -62 run scoreboard players set @s mail_data.dialog_handled 1
execute if score <restricted> variable matches 0 if score @s mail matches -62 run function pandamium:triggers/mail/dialog/build_main
execute if score <restricted> variable matches 0 if score @s mail matches -63 run scoreboard players set @s mail_data.dialog_origin 3
execute if score <restricted> variable matches 0 if score @s mail matches -63 run scoreboard players set @s mail_data.dialog_handled 1
execute if score <restricted> variable matches 0 if score @s mail matches -63 run function pandamium:triggers/mail/dialog/build_main
execute if score <restricted> variable matches 0 if score @s mail matches -64 run scoreboard players set @s mail_data.dialog_origin 4
execute if score <restricted> variable matches 0 if score @s mail matches -64 run scoreboard players set @s mail_data.dialog_handled 1
execute if score <restricted> variable matches 0 if score @s mail matches -64 run function pandamium:triggers/mail/dialog/build_main
execute if score <restricted> variable matches 0 if score @s mail matches -65 run scoreboard players set @s mail_data.dialog_origin 5
execute if score <restricted> variable matches 0 if score @s mail matches -65 run scoreboard players set @s mail_data.dialog_handled 1
execute if score <restricted> variable matches 0 if score @s mail matches -65 run function pandamium:triggers/mail/dialog/build_main
execute if score <restricted> variable matches 0 if score @s mail matches -66 run scoreboard players set @s mail_data.dialog_origin 6
execute if score <restricted> variable matches 0 if score @s mail matches -66 run scoreboard players set @s mail_data.dialog_handled 1
execute if score <restricted> variable matches 0 if score @s mail matches -66 run function pandamium:triggers/mail/dialog/build_main
execute if score <restricted> variable matches 0 if score @s mail matches -67 run scoreboard players set @s mail_data.dialog_origin 7
execute if score <restricted> variable matches 0 if score @s mail matches -67 run scoreboard players set @s mail_data.dialog_handled 1
execute if score <restricted> variable matches 0 if score @s mail matches -67 run function pandamium:triggers/mail/dialog/build_main
execute if score <restricted> variable matches 0 if score @s mail matches -68 run scoreboard players set @s mail_data.dialog_origin 8
execute if score <restricted> variable matches 0 if score @s mail matches -68 run scoreboard players set @s mail_data.dialog_handled 1
execute if score <restricted> variable matches 0 if score @s mail matches -68 run function pandamium:triggers/mail/dialog/build_main
execute if score <restricted> variable matches 0 if score @s mail matches -69 run scoreboard players set @s mail_data.dialog_origin 9
execute if score <restricted> variable matches 0 if score @s mail matches -69 run scoreboard players set @s mail_data.dialog_handled 1
execute if score <restricted> variable matches 0 if score @s mail matches -69 run function pandamium:triggers/mail/dialog/build_main
execute if score <restricted> variable matches 0 if score @s mail matches -70 run scoreboard players set @s mail_data.dialog_origin 10
execute if score <restricted> variable matches 0 if score @s mail matches -70 run scoreboard players set @s mail_data.dialog_handled 1
execute if score <restricted> variable matches 0 if score @s mail matches -70 run function pandamium:triggers/mail/dialog/build_main
# DEBUG: show scores so we can see why mail may appear blocked
# 1 opens the mail dialog from chat (only when no dialog is active); build_main resets mail itself
# A fresh 1 has no menu to return to, so clear any stale origin (mirrors options matches 1).
execute if score <restricted> variable matches 0 if score @s mail matches 1 run scoreboard players set @s mail_data.dialog_origin 0
execute if score <restricted> variable matches 0 if score @s font.dialog_active matches 0 if score @s mail matches 1 run return run function pandamium:triggers/mail/dialog/build_main
# Dialog navigation commands are also accepted when the dialog flag went stale while a
# native dialog was open. These values are reserved for the dialog router.
execute if score <restricted> variable matches 0 if score @s mail matches -24..-2 unless score @s font.dialog_active matches 1 run scoreboard players set @s font.dialog_active 1
execute if score <restricted> variable matches 0 if score @s mail matches -60..-45 unless score @s font.dialog_active matches 1 run scoreboard players set @s font.dialog_active 1
execute if score <restricted> variable matches 0 if score @s mail matches -19999..-10001 unless score @s font.dialog_active matches 1 run scoreboard players set @s font.dialog_active 1
execute if score <restricted> variable matches 0 if score @s mail matches -81..-61 unless score @s font.dialog_active matches 1 run scoreboard players set @s font.dialog_active 1
# Dynamic mail.<name> aliases land here as a bare receiver id (2..999999), indistinguishable
# from typing `/trigger mail set <id>`: open the dialog compose flow instead of the chat
# compose menu. create_mail's dialog branch (font.dialog_active=1) validates the receiver
# with dialog warnings and builds the Prepare to Send dialog. Fresh typed open, so clear any
# stale origin (like score 1 above). This also fixes the stale dialog_active=1 case, which
# previously fell through dialog/handle (no bare-id route) and silently did nothing.
execute if score <restricted> variable matches 0 if score @s mail matches 2..999999 run scoreboard players set @s font.dialog_active 1
execute if score <restricted> variable matches 0 if score @s mail matches 2..999999 run scoreboard players set @s mail_data.dialog_origin 0
execute if score <restricted> variable matches 0 if score @s mail matches 2..999999 run scoreboard players set @s mail_data.dialog_handled 1
execute if score <restricted> variable matches 0 if score @s mail matches 2..999999 run function pandamium:triggers/mail/create_mail/main
# while a dialog is open, route all mail scores to dialog handler
execute if score <restricted> variable matches 0 if score @s font.dialog_active matches 1 unless score @s mail_data.dialog_handled matches 1 run function pandamium:triggers/mail/dialog/handle
# chat logic (only when no dialog is active)
execute if score <restricted> variable matches 0 unless score @s font.dialog_active matches 1 unless score @s mail_data.dialog_handled matches 1 run function pandamium:triggers/mail/logic
tag @s remove source
scoreboard players reset @s mail
scoreboard players enable @s mail
