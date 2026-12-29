item replace block 5 0 0 contents from entity @s armor.chest
data modify storage pandamium:local functions."pandamium:impl/transient_equippable/init_slot/*".item set from block 5 0 0 item
execute unless items block 5 0 0 contents *[dyed_color] run item modify block 5 0 0 contents {type:"minecraft:toggle_tooltips",toggles:{"minecraft:dyed_color":false}}
item modify block 5 0 0 contents [{type:"minecraft:set_custom_data",tag:{pandamium:{transient_equippable:{}}}},{type:"minecraft:set_components",components:{"!minecraft:dyed_color":{},"minecraft:container":[]}},{type:"minecraft:toggle_tooltips",toggles:{"minecraft:container":false}}]
data modify block 5 0 0 item.components.minecraft:container[{slot:0}].item set from storage pandamium:local functions."pandamium:impl/transient_equippable/init_slot/*".item
execute if items block 5 0 0 contents leather_chestplate[equippable,!equippable={equip_sound:"minecraft:item.armor.equip_leather",asset_id:"minecraft:leather",slot:"chest"}] run item modify block 5 0 0 contents {type:"minecraft:set_components",components:{"minecraft:equippable":{dispensable:false,asset_id:"minecraft:leather",slot:"chest"}}}
execute if items block 5 0 0 contents leather_chestplate[!equippable|equippable={equip_sound:"minecraft:item.armor.equip_leather",asset_id:"minecraft:leather",slot:"chest"}] run item modify block 5 0 0 contents {type:"minecraft:set_components",components:{"minecraft:equippable":{dispensable:false,asset_id:"minecraft:leather",slot:"chest"}}}
item replace entity @s armor.chest from block 5 0 0 contents
scoreboard players add @s transient_equippable.items_equipped 1
scoreboard players set @s transient_equippable.time_since_worn 0
