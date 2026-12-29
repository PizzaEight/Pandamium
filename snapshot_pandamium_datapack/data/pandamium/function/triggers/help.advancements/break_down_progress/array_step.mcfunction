# Uses main.entry {item:{id:..., components:{...}}, description:{extra:[name,...]}, profile:[properties]}
# (profile normalized by array_loop). Builds a player-object sprite when the item
# has a profile, otherwise an atlas item sprite (vanilla heads / plain items),
# and appends it to main.array.
data modify storage pandamium:local functions."pandamium:triggers/help.advancements/main".sprite set value {type:"object",object:"player",player:{properties:[]},hover_event:{action:"show_text",value:""}}
data modify storage pandamium:local functions."pandamium:triggers/help.advancements/main".sprite.player.properties set from storage pandamium:local functions."pandamium:triggers/help.advancements/main".entry.profile
data modify storage pandamium:local functions."pandamium:triggers/help.advancements/main".sprite.hover_event.value set from storage pandamium:local functions."pandamium:triggers/help.advancements/main".entry.description.hover_event.value
execute unless data storage pandamium:local functions."pandamium:triggers/help.advancements/main".entry.profile[0] run function pandamium:triggers/help.advancements/break_down_progress/array_step_item
execute if data storage pandamium:local functions."pandamium:triggers/help.advancements/main".entry.profile[0] run data modify storage pandamium:local functions."pandamium:triggers/help.advancements/main".array append from storage pandamium:local functions."pandamium:triggers/help.advancements/main".sprite
