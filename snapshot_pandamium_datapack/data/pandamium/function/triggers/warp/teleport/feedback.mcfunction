# Sends the "Teleported to <name|owner's Warp>!" feedback after a successful warp teleport.
# Only for command-initiated teleports (/trigger warp / /trigger warp.<name>); dialog-button
# teleports (own warp's teleport button / a trusted player's warp button) stay silent.
execute unless data storage pandamium:temp warp_command_feedback run return 0
execute unless data storage pandamium:temp warp_entry.name[1] run return run function pandamium:triggers/warp/teleport/feedback_unnamed
data modify storage pandamium:temp warp_name_display set value ["",[{text:"",color:"green",extra:[]}]]
data modify storage pandamium:temp warp_name_display[1][0].extra append from storage pandamium:temp warp_entry.name[][]
# named segments without an explicit color inherit the surrounding green; force white instead
# (a path filter with a compound match is not allowed inline, so do it via a helper function)
function pandamium:triggers/warp/teleport/feedback_recolor
tellraw @s [{text:"[Warp]",color:"dark_green"},{text:" Teleported to ",color:"green"},{storage:"pandamium:temp",nbt:"warp_name_display",interpret:true},{text:"!",color:"green"}]
data remove storage pandamium:temp warp_name_display
