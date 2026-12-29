# Entry without a profile (vanilla mob head / plain item): render the item sprite
# from the minecraft:items atlas instead of an empty player face.
data modify storage pandamium:local functions."pandamium:triggers/help.advancements/main".sprite set value {type:"object",object:"atlas",atlas:"minecraft:items",sprite:"",hover_event:{action:"show_text",value:""}}
data modify storage pandamium:local functions."pandamium:triggers/help.advancements/main".sprite.sprite set value "minecraft:item/"
data modify storage pandamium:local functions."pandamium:triggers/help.advancements/main".sprite.sprite append from storage pandamium:local functions."pandamium:triggers/help.advancements/main".entry.item.id
data modify storage pandamium:local functions."pandamium:triggers/help.advancements/main".sprite.hover_event.value set from storage pandamium:local functions."pandamium:triggers/help.advancements/main".entry.description.hover_event.value
data modify storage pandamium:local functions."pandamium:triggers/help.advancements/main".array append from storage pandamium:local functions."pandamium:triggers/help.advancements/main".sprite
