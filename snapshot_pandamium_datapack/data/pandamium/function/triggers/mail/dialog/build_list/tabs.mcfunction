# Dialog version of print_tab_buttons: show active tabs, their counts, and the
# item-only toggle with the same labels, colors, tooltips, and trigger behavior.
execute unless score @s mail_data.inbox_tab matches 0..2 run scoreboard players set @s mail_data.inbox_tab 0
data modify storage pandamium:temp unread_tab_notifier set value ""
execute if score @s mail_data.unread_mails matches 1.. store result storage pandamium:templates macro.value.value int 1 run scoreboard players get @s mail_data.unread_mails
execute if score @s mail_data.unread_mails matches 1.. run function pandamium:utils/get/circled_number with storage pandamium:templates macro.value
execute if score @s mail_data.unread_mails matches 1.. run data modify storage pandamium:temp unread_tab_circle set from storage pandamium:temp circled_number
execute if score @s mail_data.unread_mails matches 1.. store result storage pandamium:temp unread_tab_count int 1 run scoreboard players get @s mail_data.unread_mails
execute if score @s mail_data.unread_mails matches 1.. run data modify storage pandamium:temp unread_tab_count_text set value {text:""}
execute if score @s mail_data.unread_mails matches 1.. run data modify storage pandamium:temp unread_tab_count_text.text set string storage pandamium:temp unread_tab_count
execute if score @s mail_data.unread_mails matches 1.. run data modify storage pandamium:temp unread_tab_notifier set value {text:"",extra:[{text:" ",color:"white"},{storage:"pandamium:temp",nbt:"unread_tab_circle",interpret:true,color:"#FF0000",hover_event:{action:"show_text",value:[{text:"You have ",color:"#FF0000"},{storage:"pandamium:temp",nbt:"unread_tab_count_text",interpret:true},{text:" unread mail(s) in your inbox"}]}}]}
data modify storage pandamium:temp unclaimed_tab_notifier set value ""
execute if score @s mail_data.unclaimed_items matches 1.. store result storage pandamium:templates macro.value.value int 1 run scoreboard players get @s mail_data.unclaimed_items
execute if score @s mail_data.unclaimed_items matches 1.. run function pandamium:utils/get/circled_number with storage pandamium:templates macro.value
execute if score @s mail_data.unclaimed_items matches 1.. run data modify storage pandamium:temp unclaimed_tab_circle set from storage pandamium:temp circled_number
execute if score @s mail_data.unclaimed_items matches 1.. store result storage pandamium:temp unclaimed_tab_count int 1 run scoreboard players get @s mail_data.unclaimed_items
execute if score @s mail_data.unclaimed_items matches 1.. run data modify storage pandamium:temp unclaimed_tab_count_text set value {text:""}
execute if score @s mail_data.unclaimed_items matches 1.. run data modify storage pandamium:temp unclaimed_tab_count_text.text set string storage pandamium:temp unclaimed_tab_count
execute if score @s mail_data.unclaimed_items matches 1.. run data modify storage pandamium:temp unclaimed_tab_notifier set value {text:"",extra:[{text:" ",color:"white"},{storage:"pandamium:temp",nbt:"unclaimed_tab_circle",interpret:true,color:"green",hover_event:{action:"show_text",value:[{text:"You have ",color:"green"},{storage:"pandamium:temp",nbt:"unclaimed_tab_count_text",interpret:true},{text:" unclaimed item(s) in your inbox"}]}}]}
# Dialog plain_message contents cannot interpret storage text components. Resolve the
# count and hover text into literal components before adding the notifiers to the body.
execute if score @s mail_data.unread_mails matches 1.. run data modify storage do:io input set from storage pandamium:temp unread_tab_notifier
execute if score @s mail_data.unread_mails matches 1.. run function do:text/resolve
execute if score @s mail_data.unread_mails matches 1.. run data modify storage pandamium:temp unread_tab_notifier set from storage do:io output
execute if score @s mail_data.unclaimed_items matches 1.. run data modify storage do:io input set from storage pandamium:temp unclaimed_tab_notifier
execute if score @s mail_data.unclaimed_items matches 1.. run function do:text/resolve
execute if score @s mail_data.unclaimed_items matches 1.. run data modify storage pandamium:temp unclaimed_tab_notifier set from storage do:io output
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"Tabs: ",color:"gray",bold:true}],width:400}
# All tab
execute if score @s mail_data.inbox_tab matches 0 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"[All]",color:"white",underlined:true,extra:[{text:""}]}
execute unless score @s mail_data.inbox_tab matches 0 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"[All]",color:"white",extra:[{text:""}],hover_event:{action:"show_text",value:[{text:"Click to go to "},{text:"All",bold:true},{text:" tab"}]},click_event:{action:"run_command",command:"trigger mail set -10"}}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:" "}
# Unread tab
execute if score @s mail_data.inbox_tab matches 1 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"[Unread]",color:"white",underlined:true,extra:[{text:""}]}
execute unless score @s mail_data.inbox_tab matches 1 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"[Unread]",color:"white",extra:[{text:""}],hover_event:{action:"show_text",value:[{text:"Click to go to "},{text:"Unread",bold:true},{text:" tab"}]},click_event:{action:"run_command",command:"trigger mail set -11"}}
execute if score @s mail_data.unread_mails matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[-1].extra append from storage pandamium:temp unread_tab_notifier.extra[]
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:" "}
# Unclaimed Items tab
execute if score @s mail_data.inbox_tab matches 2 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"[Unclaimed Items]",color:"white",underlined:true,extra:[{text:""}]}
execute unless score @s mail_data.inbox_tab matches 2 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"[Unclaimed Items]",color:"white",extra:[{text:""}],hover_event:{action:"show_text",value:[{text:"Click to go to "},{text:"Unclaimed Items",bold:true},{text:" tab"}]},click_event:{action:"run_command",command:"trigger mail set -12"}}
execute if score @s mail_data.unclaimed_items matches 1.. run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents[-1].extra append from storage pandamium:temp unclaimed_tab_notifier.extra[]
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:" "}
# Item-only toggle
execute if score @s mail_data.show_messageless matches 0 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"☐",color:"gray",shadow_color:[0.5,0.5,0.5,1.0],hover_event:{action:"show_text",value:"Click to show item-only mails"},click_event:{action:"run_command",command:"trigger mail set -9"}}
execute if score @s mail_data.show_messageless matches 1 run data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body[-1].contents append value {text:"☑",color:"green",shadow_color:[0.5,0.5,0.5,1.0],hover_event:{action:"show_text",value:"Click to hide item-only mails"},click_event:{action:"run_command",command:"trigger mail set -9"}}
