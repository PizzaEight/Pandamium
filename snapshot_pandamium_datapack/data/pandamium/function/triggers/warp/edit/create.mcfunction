# Creates a warp for supporters at their current location.
execute unless predicate pandamium:player/can_create_warp run return run function pandamium:triggers/warp/print_menu/main
function pandamium:utils/database/players/load/self
execute store result storage pandamium:temp warp.owner int 1 run scoreboard players get @s id
function pandamium:triggers/warp/edit/create_append with storage pandamium:temp warp
function pandamium:triggers/warp/edit/set_location with storage pandamium:temp warp
execute store result score <x> variable run data get entity @s Pos[0]
execute store result score <y> variable run data get entity @s Pos[1]
execute store result score <z> variable run data get entity @s Pos[2]
function pandamium:utils/get/dimension_string_id/from_position
function pandamium:utils/log {args:{message:\
    [\
        {\
            text: 'event="player_set_warp",data={"username":"'\
        },\
        {\
            storage:"pandamium.db.players:io",nbt:"selected.entry.username",interpret:true\
        },\
        {\
            text: ',"pos":['\
        },\
        {\
            score: {\
                name: "<x>",\
                objective: "variable"\
            }\
        },\
        {\
            text: ','\
        },\
        {\
            score: {\
                name: "<y>",\
                objective: "variable"\
            }\
        },\
        {\
            text: ','\
        },\
        {\
            score: {\
                name: "<z>",\
                objective: "variable"\
            }\
        },\
        {\
            text: '],"dimension":"'\
        },\
        {\
            storage: "pandamium:temp",\
            nbt: "dimension_string_id",\
            interpret: true\
        },\
        {\
            text: '"}'\
        }\
    ]\
}}
# register the dynamic warp.<username>_s_warp trigger right away
data modify storage pandamium:temp warp_ensure set value {}
data modify storage pandamium:temp warp_ensure.owner set from storage pandamium:temp warp.owner
function pandamium:impl/warp_triggers/ensure/main with storage pandamium:temp warp_ensure
function pandamium:triggers/warp/edit/show
