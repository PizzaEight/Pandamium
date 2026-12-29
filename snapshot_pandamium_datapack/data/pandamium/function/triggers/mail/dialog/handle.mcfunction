# Dialog router for trigger mail. Runs when font.dialog_active == 1 (and 1 is also
# reachable from chat to open the dialog the first time).
# Sets mail_data.dialog_handled = 1 when the score is consumed; unknown scores leave it 0
# so main.mcfunction can fall back to the existing chat logic.
scoreboard players set @s mail_data.dialog_handled 0

# Body-text clicks get no click sound from the client, so play ui.button.click here (mirrors
# item_font/logic). Native buttons (Done, confirmation Yes/No, notice Ok) already click
# client-side, so they must stay silent server-side or they double-play: they use the
# native-only scores -22/-23, the silent scores -49..-81 (translated to the shared body
# scores below, keeping routing/side effects identical, plus the -61..-81 dynamic-origin
# entry/exit codes handled in main and below), or silent direct ids -4999999..-4000001.
# -1 (chat menu) and 1 (opening the main menu) are silent too.
execute at @s unless score @s mail matches -1 unless score @s mail matches 1 unless score @s mail matches -23..-22 unless score @s mail matches -81..-49 unless score @s mail matches -4999999..-4000001 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute if score @s mail matches -49 run scoreboard players set @s mail -13
execute if score @s mail matches -50 run scoreboard players set @s mail -20
execute if score @s mail matches -51 run scoreboard players set @s mail -2
execute if score @s mail matches -52 run scoreboard players set @s mail -3
execute if score @s mail matches -53 run scoreboard players set @s mail -4
execute if score @s mail matches -54 run scoreboard players set @s mail -6
execute if score @s mail matches -55 run scoreboard players set @s mail -7
execute if score @s mail matches -56 run scoreboard players set @s mail 1000004
execute if score @s mail matches -57 run scoreboard players set @s mail -42
execute if score @s mail matches -58 run scoreboard players set @s mail -30
execute if score @s mail matches -59 run scoreboard players set @s mail -43
execute if score @s mail matches -60 run scoreboard players set @s mail -31
scoreboard players set <silent_direct> variable 2000000
execute if score @s mail matches -4999999..-4000001 run scoreboard players operation @s mail += <silent_direct> variable

# -1: open the chat menu (also reachable from chat when the dialog flag went stale)
execute if score @s mail matches -1 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -1 run scoreboard players set @s font.dialog_active 0
execute if score @s mail matches -1 run return run function pandamium:triggers/mail/print_start_menu/main
# 1: open the main mail dialog (fresh open: clear any stale origin, as in main)
execute if score @s mail matches 1 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches 1 run scoreboard players set @s mail_data.dialog_origin 0
execute if score @s mail matches 1 run return run function pandamium:triggers/mail/dialog/build_main

# -2..-7: mailbox list dialogs (also remember the list type for pagination)
execute if score @s mail matches -7..-2 run scoreboard players reset @s mail_data.mail_page
execute if score @s mail matches -2 run scoreboard players set @s mail_data.last_list_type 0
execute if score @s mail matches -3 run scoreboard players set @s mail_data.last_list_type 1
execute if score @s mail matches -4 run scoreboard players set @s mail_data.last_list_type 3
execute if score @s mail matches -6 run scoreboard players set @s mail_data.last_list_type 4
execute if score @s mail matches -7 run scoreboard players set @s mail_data.last_list_type 5
execute if score @s mail matches -2 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -2 run return run function pandamium:triggers/mail/dialog/build_list {type:"inbox",self:1}
execute if score @s mail matches -3 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -3 run return run function pandamium:triggers/mail/dialog/build_list {type:"outbox",self:1}
execute if score @s mail matches -4 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -4 run return run function pandamium:triggers/mail/dialog/build_list {type:"drafts",self:1}
execute if score @s mail matches -5 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -5 run return run function pandamium:triggers/mail/dialog/build_compose_v2
execute if score @s mail matches -6 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -6 run return run function pandamium:triggers/mail/dialog/build_list {type:"news_feed_inbox",self:1}
execute if score @s mail matches -7 if predicate pandamium:player/min_staff_perms/helper run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -7 if predicate pandamium:player/min_staff_perms/helper run return run function pandamium:triggers/mail/dialog/build_list {type:"staff_inbox",self:1}
execute if score @s mail matches -7 unless predicate pandamium:player/min_staff_perms/helper run return run tellraw @s [{text:"[Mail]",color:"dark_red"},{text:" Staff only.",color:"red"}]

# -8: search online players dialog (textbox input + clickable results, warp/add_player style)
execute if score @s mail matches -8 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -8 run return run function pandamium:triggers/mail/dialog/build_search_v2 {search:""}

# -20: Send Mail dialog v2 (compose - player list, search, mailboxes)
execute if score @s mail matches -20 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -20 run return run function pandamium:triggers/mail/dialog/build_compose_v2

# -21: Search Offline Players dialog v2 (warp-style keyboard)
execute if score @s mail matches -21 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -21 run return run function pandamium:triggers/mail/dialog/build_search_v2 {search:""}

# -22: Prepare to Send dialog v2 (modifications, confirm send)
execute if score @s mail matches -22 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -22 run scoreboard players set @s font.dialog_mode 0
execute if score @s mail matches -22 run scoreboard players set @s font.dialog_grad_pick 0
execute if score @s mail matches -22 run scoreboard players reset @s font.gradient.left_colour
execute if score @s mail matches -22 run return run function pandamium:triggers/mail/dialog/build_prepare_v2

# -23: Message Editor dialog v2 (item_font style text inputs)
execute if score @s mail matches -23 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -23 run return run function pandamium:triggers/mail/dialog/build_message_editor_v2

# Message editor target, text style, and color controls.
execute if score @s mail matches -40 run scoreboard players set @s mail_data.message_editor_field 0
execute if score @s mail matches -41 run scoreboard players set @s mail_data.message_editor_field 1
execute if score @s mail matches -43..-42 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -42 run return run function pandamium:triggers/mail/dialog/message_editor_v2/remove_title_line
execute if score @s mail matches -43 run return run function pandamium:triggers/mail/dialog/message_editor_v2/remove_message_line
execute if score @s mail matches -44 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -44 run return run function pandamium:triggers/mail/dialog/message_editor_v2/next_line
# -45..-48: confirm removing/clearing editor segments; routed through the trigger (instead of a
# client-side show_dialog click) so these clicks play the UI button sound above too
execute if score @s mail matches -45 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -45 run return run dialog show @s {type:"minecraft:confirmation",title:"Remove Last Segment",body:{type:"minecraft:plain_message",contents:"Are you sure you want to remove the last segment from the mail title?",width:400},after_action:"wait_for_response",yes:{label:{translate:"gui.yes"},action:{type:"minecraft:run_command",command:"trigger mail set -57"}},no:{label:{translate:"gui.no"},action:{type:"minecraft:run_command",command:"trigger mail set -23"}}}
execute if score @s mail matches -46 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -46 run return run dialog show @s {type:"minecraft:confirmation",title:"Clear Title",body:{type:"minecraft:plain_message",contents:"Are you sure you want to clear the entire mail title?",width:400},after_action:"wait_for_response",yes:{label:{translate:"gui.yes"},action:{type:"minecraft:run_command",command:"trigger mail set -58"}},no:{label:{translate:"gui.no"},action:{type:"minecraft:run_command",command:"trigger mail set -23"}}}
execute if score @s mail matches -47 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -47 run return run dialog show @s {type:"minecraft:confirmation",title:"Remove Last Segment",body:{type:"minecraft:plain_message",contents:"Are you sure you want to remove the last segment from the mail message?",width:400},after_action:"wait_for_response",yes:{label:{translate:"gui.yes"},action:{type:"minecraft:run_command",command:"trigger mail set -59"}},no:{label:{translate:"gui.no"},action:{type:"minecraft:run_command",command:"trigger mail set -23"}}}
execute if score @s mail matches -48 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -48 run return run dialog show @s {type:"minecraft:confirmation",title:"Clear Message",body:{type:"minecraft:plain_message",contents:"Are you sure you want to clear the entire mail message?",width:400},after_action:"wait_for_response",yes:{label:{translate:"gui.yes"},action:{type:"minecraft:run_command",command:"trigger mail set -60"}},no:{label:{translate:"gui.no"},action:{type:"minecraft:run_command",command:"trigger mail set -23"}}}
execute if score @s mail matches -30 run scoreboard players set @s mail_data.message_editor_field 0
execute if score @s mail matches -31 run scoreboard players set @s mail_data.message_editor_field 1
execute if score @s mail matches -31..-30 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -31..-30 run return run function pandamium:triggers/mail/dialog/message_editor_v2/clear_field
execute if score @s mail matches -41..-40 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -41..-40 run return run function pandamium:triggers/mail/dialog/build_message_editor_v2
execute if score @s mail matches -9001 run scoreboard players set @s font.dialog_mode 0
execute if score @s mail matches -9001 run scoreboard players set @s font.dialog_grad_pick 0
execute if score @s mail matches -9001 run scoreboard players reset @s font.gradient.left_colour
execute if score @s mail matches -9002 run scoreboard players set @s font.dialog_mode 1
execute if score @s mail matches -9002 run scoreboard players set @s font.dialog_grad_pick 0
execute if score @s mail matches -9002 run scoreboard players reset @s font.gradient.left_colour
execute if score @s mail matches -9002..-9001 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -9002..-9001 run return run function pandamium:triggers/mail/dialog/build_message_editor_v2
execute if score @s mail matches -9003 run scoreboard players set @s font.color_target 0
execute if score @s mail matches -9004 run scoreboard players set @s font.color_target 1
execute if score @s mail matches -9004..-9003 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -9004..-9003 run return run function pandamium:triggers/mail/dialog/build_message_editor_v2
execute if score @s mail matches -9005 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -9005 run return run function pandamium:triggers/mail/dialog/message_editor_v2/apply_tool
execute if score @s mail matches -299..-101 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -299..-101 run return run function pandamium:triggers/mail/dialog/message_editor_v2/apply_tool
execute if score @s mail matches -1032..-1001 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -1032..-1001 run return run function pandamium:triggers/mail/dialog/message_editor_v2/apply_tool

# -9: toggle show messageless (inbox)
execute if score @s mail matches -9 run scoreboard players operation <show_messageless> variable = @s mail_data.show_messageless
execute if score @s mail matches -9 if score <show_messageless> variable matches 0 run scoreboard players set @s mail_data.show_messageless 1
execute if score @s mail matches -9 if score <show_messageless> variable matches 1 run scoreboard players set @s mail_data.show_messageless 0
execute if score @s mail matches -9 unless score <show_messageless> variable matches 0..1 run scoreboard players set @s mail_data.show_messageless 1
execute if score @s mail matches -9 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -9 run return run function pandamium:triggers/mail/dialog/build_list {type:"inbox",self:1}

# -10..-12: inbox tab
execute if score @s mail matches -10 run scoreboard players set @s mail_data.inbox_tab 0
execute if score @s mail matches -10 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -10 run return run function pandamium:triggers/mail/dialog/build_list {type:"inbox",self:1}
execute if score @s mail matches -11 run scoreboard players set @s mail_data.inbox_tab 1
execute if score @s mail matches -11 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -11 run return run function pandamium:triggers/mail/dialog/build_list {type:"inbox",self:1}
execute if score @s mail matches -12 run scoreboard players set @s mail_data.inbox_tab 2
execute if score @s mail matches -12 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -12 run return run function pandamium:triggers/mail/dialog/build_list {type:"inbox",self:1}

# -10001..-19999: list pagination (page = -score - 10001, 0-based); reopens the last viewed list
execute if score @s mail matches -19999..-10001 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -19999..-10001 run scoreboard players operation @s mail_data.mail_page = @s mail
execute if score @s mail matches -19999..-10001 run scoreboard players operation @s mail_data.mail_page *= #-1 constant
execute if score @s mail matches -19999..-10001 run scoreboard players remove @s mail_data.mail_page 10001
execute if score @s mail matches -19999..-10001 if score @s mail_data.last_list_type matches 0 run return run function pandamium:triggers/mail/dialog/build_list {type:"inbox",self:1}
execute if score @s mail matches -19999..-10001 if score @s mail_data.last_list_type matches 1 run return run function pandamium:triggers/mail/dialog/build_list {type:"outbox",self:1}
execute if score @s mail matches -19999..-10001 if score @s mail_data.last_list_type matches 2 run return run function pandamium:triggers/mail/dialog/build_list {type:"server_outbox",self:1}
execute if score @s mail matches -19999..-10001 if score @s mail_data.last_list_type matches 3 run return run function pandamium:triggers/mail/dialog/build_list {type:"drafts",self:1}
execute if score @s mail matches -19999..-10001 if score @s mail_data.last_list_type matches 4 run return run function pandamium:triggers/mail/dialog/build_list {type:"news_feed_inbox",self:1}
execute if score @s mail matches -19999..-10001 if score @s mail_data.last_list_type matches 5 run return run function pandamium:triggers/mail/dialog/build_list {type:"staff_inbox",self:1}

# 1000004: server outbox (debug, senior mods) — chat value kept so the dialog button can use it
execute if score @s mail matches 1000004 if predicate pandamium:player/min_staff_perms/senior_moderator if score @s send_extra_debug_info matches 2.. run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches 1000004 if predicate pandamium:player/min_staff_perms/senior_moderator if score @s send_extra_debug_info matches 2.. run scoreboard players reset @s mail_data.mail_page
execute if score @s mail matches 1000004 if predicate pandamium:player/min_staff_perms/senior_moderator if score @s send_extra_debug_info matches 2.. run scoreboard players set @s mail_data.last_list_type 2
execute if score @s mail matches 1000004 if predicate pandamium:player/min_staff_perms/senior_moderator if score @s send_extra_debug_info matches 2.. run return run function pandamium:triggers/mail/dialog/build_list {type:"server_outbox",self:1}

# Direct mail and draft IDs are also valid dialog return targets (used after read-mail
# validation notices so Done returns to the same mail or draft).
execute if score @s mail matches -2999999..-2000001 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -2999999..-2000001 store result storage pandamium:templates macro.mail__open.id int 1 run scoreboard players get @s id
execute if score @s mail matches -2999999..-2000001 run return run function pandamium:triggers/mail/dialog/build_open with storage pandamium:templates macro.mail__open
execute if score @s mail matches -3999999..-3000001 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -3999999..-3000001 run return run function pandamium:triggers/mail/open_draft/main

# -13: back to main menu dialog
execute if score @s mail matches -13 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -13 run return run function pandamium:triggers/mail/dialog/build_main

# -71: dynamic Close from the main mail dialog (origin 0 / typed /trigger mail):
# clear the dialog entirely, like the Options root Close.
execute if score @s mail matches -71 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -71 run scoreboard players reset @s mail_data.dialog_origin
execute if score @s mail matches -71 run scoreboard players set @s font.dialog_active 0
execute if score @s mail matches -71 run return run dialog clear @s

# -72..-81: dynamic Done exits from the main mail dialog, returning to the menu
# recorded in mail_data.dialog_origin (mirrors the Options root -100012/-100023..-100031).
execute if score @s mail matches -72 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -72 run scoreboard players reset @s mail_data.dialog_origin
execute if score @s mail matches -72 run scoreboard players set @s font.dialog_active 0
execute if score @s mail matches -72 run return run dialog show @s pandamium:options
execute if score @s mail matches -73 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -73 run scoreboard players reset @s mail_data.dialog_origin
execute if score @s mail matches -73 run scoreboard players set @s font.dialog_active 0
execute if score @s mail matches -73 run return run dialog show @s pandamium:help/all_menus
execute if score @s mail matches -74 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -74 run scoreboard players reset @s mail_data.dialog_origin
execute if score @s mail matches -74 run scoreboard players set @s font.dialog_active 0
execute if score @s mail matches -74 run return run dialog show @s pandamium:quick_actions
execute if score @s mail matches -75 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -75 run scoreboard players reset @s mail_data.dialog_origin
execute if score @s mail matches -75 run scoreboard players set @s font.dialog_active 0
execute if score @s mail matches -75 run return run dialog show @s pandamium:quick_actions/aggressive
execute if score @s mail matches -76 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -76 run scoreboard players reset @s mail_data.dialog_origin
execute if score @s mail matches -76 run scoreboard players set @s font.dialog_active 0
execute if score @s mail matches -76 run return run dialog show @s pandamium:quick_actions/brown
execute if score @s mail matches -77 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -77 run scoreboard players reset @s mail_data.dialog_origin
execute if score @s mail matches -77 run scoreboard players set @s font.dialog_active 0
execute if score @s mail matches -77 run return run dialog show @s pandamium:quick_actions/lazy
execute if score @s mail matches -78 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -78 run scoreboard players reset @s mail_data.dialog_origin
execute if score @s mail matches -78 run scoreboard players set @s font.dialog_active 0
execute if score @s mail matches -78 run return run dialog show @s pandamium:quick_actions/playful
execute if score @s mail matches -79 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -79 run scoreboard players reset @s mail_data.dialog_origin
execute if score @s mail matches -79 run scoreboard players set @s font.dialog_active 0
execute if score @s mail matches -79 run return run dialog show @s pandamium:quick_actions/weak
execute if score @s mail matches -80 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -80 run scoreboard players reset @s mail_data.dialog_origin
execute if score @s mail matches -80 run scoreboard players set @s font.dialog_active 0
execute if score @s mail matches -80 run return run dialog show @s pandamium:quick_actions/worried
execute if score @s mail matches -81 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -81 run scoreboard players reset @s mail_data.dialog_origin
execute if score @s mail matches -81 run scoreboard players set @s font.dialog_active 0
execute if score @s mail matches -81 run return run dialog show @s pandamium:guide/options

# -14: close the dialog
execute if score @s mail matches -14 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -14 run scoreboard players set @s font.dialog_active 0
execute if score @s mail matches -14 run tellraw @s [{text:"[Mail]",color:"dark_green"},{text:" Dialog closed.",color:"green"}]

# -2146999999..-2146000001: stored click events (e.g. open a mail from a list entry, set receiver)
execute if score @s mail matches -2146999999..-2146000001 run scoreboard players set @s mail_data.dialog_handled 1
execute if score @s mail matches -2146999999..-2146000001 run return run function pandamium:triggers/mail/click_events/main

# If no dialog case matched, reset dialog_active so mail can fall back to chat logic
execute if score @s mail_data.dialog_handled matches 0 run scoreboard players set @s font.dialog_active 0
