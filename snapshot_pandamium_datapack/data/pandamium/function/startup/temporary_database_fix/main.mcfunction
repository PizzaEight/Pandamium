# check done
execute if score <completed_database_fix_version> global matches 1023.. run return 0
scoreboard players set <completed_database_fix_version> global 1023
# voting streaks patch
data modify storage pandamium.db.players:data entries[{data:{voting:{streaks:[{active:1b}]}}}].data.voting.streaks[{active:1b}].last_vote_datetime set value 838165434
# scoreboards
#scoreboard objectives remove optn.enable_mini_block_help_trigger
#scoreboard objectives remove help.Mini_Blocks
# remove stale home-name trigger objectives (orphaned by home-name editor rework;
# live aliases re-register on join and recreate their objectives)
scoreboard objectives remove home.121212
scoreboard objectives remove home.Hi
scoreboard objectives remove home.TEST
scoreboard objectives remove home.test_z
scoreboard objectives remove home.Fix_Test_2
scoreboard objectives remove home.Fix_Test
scoreboard objectives remove home.33h__51m
scoreboard objectives remove home.121212121212
scoreboard objectives remove home.Diamond_Sword12
scoreboard objectives remove dynamic_trigger_enabled.home.121212
scoreboard objectives remove dynamic_trigger_enabled.home.Hi
scoreboard objectives remove dynamic_trigger_enabled.home.TEST
scoreboard objectives remove dynamic_trigger_enabled.home.test_z
scoreboard objectives remove dynamic_trigger_enabled.home.Fix_Test_2
scoreboard objectives remove dynamic_trigger_enabled.home.Fix_Test
scoreboard objectives remove dynamic_trigger_enabled.home.33h__51m
scoreboard objectives remove dynamic_trigger_enabled.home.121212121212
scoreboard objectives remove dynamic_trigger_enabled.home.Diamond_Sword12
# legacy editor objectives (pre-rename of the editor scores to namehome.*)
scoreboard objectives remove home.color
scoreboard objectives remove home.color_mode
scoreboard objectives remove home.grad1
scoreboard objectives remove home.grad2
scoreboard objectives remove home.grad_pick
scoreboard objectives remove home.mode
scoreboard objectives remove home.target
scoreboard objectives remove home.surface
scoreboard objectives remove dynamic_trigger_enabled.home.color
scoreboard objectives remove dynamic_trigger_enabled.home.color_mode
scoreboard objectives remove dynamic_trigger_enabled.home.grad1
scoreboard objectives remove dynamic_trigger_enabled.home.grad2
scoreboard objectives remove dynamic_trigger_enabled.home.grad_pick
scoreboard objectives remove dynamic_trigger_enabled.home.mode
scoreboard objectives remove dynamic_trigger_enabled.home.target
scoreboard objectives remove dynamic_trigger_enabled.home.surface
# announce
#function pandamium:utils/log {args:{tell_online:true,message:"Datafixer started"}}
# run instantly
#data modify storage pandamium.leader_boards:data leader_boards_old set from storage pandamium.leader_boards:data leader_boards
#data remove storage pandamium.leader_boards:data leader_boards
# schedule fixes
#function pandamium:utils/leader_board/refresh_leader_board/all
#data modify storage pandamium:queue entries append value {action:"datafixer.db.players",meta:{do_bossbar:true}}
#data modify storage pandamium:queue entries append value {action:"datafixer.db.mail",meta:{do_bossbar:true}}
#data modify storage pandamium:queue entries append value {action:"datafixer.db.entities",meta:{do_bossbar:true}}
# complete instantly
#function pandamium:utils/log {args:{tell_online:true,message:"Datafixer finished"}}
return 1
