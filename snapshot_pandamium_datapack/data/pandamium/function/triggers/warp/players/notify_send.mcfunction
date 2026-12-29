# Builds and sends the warp trust change message to the online player $(target).
# Arguments: target, trusted (1b = added, 0b = removed)
# Display segments are read from pandamium:temp warp_notify.name; warp_notify.named (1b)
# means a custom name ("visit the <name> warp!"), otherwise name holds the
# "<owner>'s Warp" fallback segments ("visit <owner>'s Warp!"), like teleport/feedback.
$execute if data storage pandamium:temp warp_notify{trusted:$(trusted)} run data modify storage pandamium:temp warp_notify.message set value [{text:"[Warp] ",color:"dark_green"},{text:"You have been given the ability to visit",color:"green",extra:[]}]
$execute unless data storage pandamium:temp warp_notify{trusted:$(trusted)} run data modify storage pandamium:temp warp_notify.message set value [{text:"[Warp] ",color:"dark_red"},{text:"You no longer have the ability to visit",color:"red",extra:[]}]
$execute if data storage pandamium:temp warp_notify{trusted:$(trusted)} if data storage pandamium:temp warp_notify{named:1b} run data modify storage pandamium:temp warp_notify.message[1].extra append value {text:" the ",color:"green"}
$execute unless data storage pandamium:temp warp_notify{trusted:$(trusted)} if data storage pandamium:temp warp_notify{named:1b} run data modify storage pandamium:temp warp_notify.message[1].extra append value {text:" the ",color:"red"}
$execute if data storage pandamium:temp warp_notify{trusted:$(trusted)} unless data storage pandamium:temp warp_notify{named:1b} run data modify storage pandamium:temp warp_notify.message[1].extra append value {text:" ",color:"green"}
$execute unless data storage pandamium:temp warp_notify{trusted:$(trusted)} unless data storage pandamium:temp warp_notify{named:1b} run data modify storage pandamium:temp warp_notify.message[1].extra append value {text:" ",color:"red"}
execute if data storage pandamium:temp warp_notify{named:1b} run data modify storage pandamium:temp warp_notify.message[1].extra append value {text:"",color:"white",extra:[]}
execute if data storage pandamium:temp warp_notify{named:1b} run data modify storage pandamium:temp warp_notify.message[1].extra[-1].extra append from storage pandamium:temp warp_notify.name[][]
execute unless data storage pandamium:temp warp_notify{named:1b} run data modify storage pandamium:temp warp_notify.message[1].extra append from storage pandamium:temp warp_notify.name[]
$execute if data storage pandamium:temp warp_notify{trusted:$(trusted)} if data storage pandamium:temp warp_notify{named:1b} run data modify storage pandamium:temp warp_notify.message[1].extra append value {text:" warp!",color:"green"}
$execute unless data storage pandamium:temp warp_notify{trusted:$(trusted)} if data storage pandamium:temp warp_notify{named:1b} run data modify storage pandamium:temp warp_notify.message[1].extra append value {text:" warp!",color:"red"}
$execute if data storage pandamium:temp warp_notify{trusted:$(trusted)} unless data storage pandamium:temp warp_notify{named:1b} run data modify storage pandamium:temp warp_notify.message[1].extra append value {text:"!",color:"green"}
$execute unless data storage pandamium:temp warp_notify{trusted:$(trusted)} unless data storage pandamium:temp warp_notify{named:1b} run data modify storage pandamium:temp warp_notify.message[1].extra append value {text:"!",color:"red"}
$execute as @a[scores={id=$(target)},limit=1] run tellraw @s {storage:"pandamium:temp",nbt:"warp_notify.message",interpret:true}
