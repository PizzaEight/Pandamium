# Dynamic exit (mirrors triggers/options): -71 Close clears (typed opens), -72 Done returns
# to Supporter Features (supporter-dialog opens set pose.dialog_origin 1). First, so exits
# work regardless of restrictions/handlers below.
execute if score @s pose matches -71 run scoreboard players reset @s pose.dialog_origin
execute if score @s pose matches -71 run scoreboard players set @s font.dialog_active 0
execute if score @s pose matches -71 run return run dialog clear @s
execute if score @s pose matches -72 run scoreboard players reset @s pose.dialog_origin
execute if score @s pose matches -72 run scoreboard players set @s font.dialog_active 0
execute if score @s pose matches -72 run return run dialog show @s pandamium:supporter_features
# -73 preserve: confirmation-cancel rebuilds re-open the dialog without touching the origin
execute if score @s pose matches -73 run scoreboard players set @s font.dialog_active 1
execute if score @s pose matches -73 run return run function pandamium:triggers/pose/dialog/open
execute if score @s pose matches 1000 run scoreboard players set @s font.from_supporter 1
execute if score @s pose matches 1000 run scoreboard players set @s pose.dialog_origin 1
execute if score @s pose matches 1000 run scoreboard players set @s pose 2
execute unless predicate pandamium:player/min_gameplay_perms/supporter unless predicate pandamium:player/min_staff_perms/helper if score @s font.from_supporter matches 1 run return run function pandamium:triggers/font_dialog/supporter_notice {title:"Armour Stand Posing",desc:"This command would let you pose any armour stand and even make it float, be invisible, and more!"}
execute unless predicate pandamium:player/min_gameplay_perms/supporter unless predicate pandamium:player/min_staff_perms/helper run return run tellraw @s [{text:"[Pose]",color:"dark_red"},{storage:"pandamium:dictionary",nbt:"triggers.supporter_only_trigger",interpret:true},{text:"\n This command would let you pose any armour stand and even make it float, be invisible, and more!",color:"gray"}]
execute unless predicate pandamium:player/min_gameplay_perms/supporter if predicate pandamium:player/min_staff_perms/helper unless score @s pose matches -403 run return run tellraw @s [{text:"[Pose]",color:"dark_red"},{storage:"pandamium:dictionary",nbt:"triggers.supporter_only_trigger",interpret:true,extra:[" ",{text:"[🔓]",color:"yellow",hover_event:{action:"show_text",value:[{text:"Click to ",color:"yellow"},{text:"Unlock",bold:true}," the armour stand",{text:"\n(Staff Only)",color:"#7E7E2A"}]},click_event:{action:"run_command",command:"trigger pose set -403"}}]}]

# Warning surface: derive dialog-vs-chat context from this dispatch before any restriction
# checks, so a stale font.dialog_active (left by an ESC-closed dialog) cannot flip warnings
# to the wrong surface. Supporter-dialog entries (font.from_supporter 1) are dialog-context;
# fresh typed opens and chat-menu codes are chat-context; dialog clicks keep the builder flag.
execute if score @s font.from_supporter matches 1 run scoreboard players set @s font.dialog_active 1
execute if score @s pose matches 0..1 run scoreboard players set @s font.dialog_active 0
execute if score @s pose matches 2 unless score @s font.from_supporter matches 1 run scoreboard players set @s font.dialog_active 0
execute if score @s pose matches 3 run scoreboard players set @s font.dialog_active 0
# Restrictions - check these first, show dialog warning if in dialog, chat warning if not
execute if score @s font.dialog_active matches 1 if predicate pandamium:in_spawn unless predicate pandamium:player/min_staff_perms/senior_moderator run return run function pandamium:triggers/font_dialog/pose_warning {text:"You cannot use this trigger at spawn!",close_dialog:"pandamium:supporter_features"}
execute if predicate pandamium:in_spawn unless predicate pandamium:player/min_staff_perms/senior_moderator run return run tellraw @s [{text:"[Pose]",color:"dark_red"},{text:" You cannot use this trigger at spawn!",color:"red"}]
execute if score @s font.dialog_active matches 1 if entity @s[gamemode=spectator] run return run function pandamium:triggers/font_dialog/pose_warning {text:"You cannot use this trigger in spectator mode!",close_dialog:"pandamium:supporter_features"}
execute if entity @s[gamemode=spectator] run return run tellraw @s [{text:"[Pose]",color:"dark_red"},{text:" You cannot use this trigger in spectator mode!",color:"red"}]

# Menu: `trigger pose` / `set 1` opens the CHAT MENU with chat warnings; `set 2` opens the DIALOG with dialog warnings
# The dialog click actions run `trigger pose set <code>` (code 0..1 = "use chat menu"), so the
# dialog_active flag MUST be cleared here whenever a pose/action score arrives (anything other
# than the dialog-open code 2), otherwise chat clicks would rebuild the dialog instead.
execute if score <returned> variable matches 0 if score @s pose matches 0..1 run scoreboard players set @s font.dialog_active 0
execute if score <returned> variable matches 0 if score @s pose matches 0..1 run return run function pandamium:triggers/pose/print_menu
execute if score <returned> variable matches 0 if score @s pose matches 2 unless score @s font.from_supporter matches 1 run scoreboard players set @s pose.dialog_origin 0
execute if score <returned> variable matches 0 if score @s pose matches 2 run return run function pandamium:triggers/pose/dialog/open
# pose 3: silent dialog close (used by warning notices' Ok button so they don't loop) — does nothing.
execute if score <returned> variable matches 0 if score @s pose matches 3 run scoreboard players set @s font.dialog_active 0
execute if score <returned> variable matches 0 if score @s pose matches 3 run scoreboard players set <returned> variable 1
execute unless predicate pandamium:player/min_staff_perms/helper run scoreboard players set @s[scores={pose=-403}] pose 0
scoreboard players operation <pose> variable = @s pose
execute anchored eyes positioned ^ ^ ^ summon snowball run function pandamium:triggers/pose/as_raycast
# In-dialog: rebuild the dialog after every edit attempt so the toggle highlights stay fresh.
# do_edit stores the edited target's NBT in pose.nbt; mirror it into the dialog snapshot. The
# armour-stand sound (chat plays it via the line below; the dialog needs it explicitly here).
# pose_warning notices set dialog_confirm_pending to 1 so the rebuild doesn't overwrite them.
# NOTE: logic still runs as the PLAYER (only the action chain switches to the armour stand via
# on origin), so @s font.dialog_active is correct here.
execute if score @s font.dialog_active matches 1 run data modify storage pandamium:temp pose.dialog_nbt set from storage pandamium:temp pose.nbt
execute if score @s font.dialog_active matches 1 if score <returned> variable matches 1 if score <sound> variable matches 1.. run function pandamium:triggers/pose/sound
execute if score @s font.dialog_active matches 1 if score <returned> variable matches 1 if score <sound> variable matches 1.. run playsound ui.button.click master @s
execute if score @s font.dialog_active matches 1 unless score @s font.dialog_confirm_pending matches 1 run return run function pandamium:triggers/pose/dialog/build
scoreboard players set @s font.dialog_confirm_pending 0
execute if score <returned> variable matches 1 if score <sound> variable matches 1.. run function pandamium:triggers/pose/sound
execute if score <returned> variable matches 1 if score <sound> variable matches 1.. run playsound ui.button.click master @s
# invalid option: only for non-action pose values (actions are negative)
execute if score <returned> variable matches 0 if score @s pose matches ..-1 run scoreboard players set <returned> variable 1
execute if score <returned> variable matches 0 run tellraw @s [{text:"[Pose] ",color:"dark_red"},{text:"That is not a valid option!",color:"red"}]