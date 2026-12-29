# Resolves the currently selected dye colour(s) into name components for the dialog's Current: row.
# Reads custom_dye.colors from the player database (loaded here) and maps the RGB int(s) back to
# colour names using the same table as impl/font/get_colour (ids 1..44).
# Output: pandamium:temp dye_current.left / dye_current.right ({text:<name>,color:<hex>}).
function pandamium:utils/database/players/load/self
data remove storage pandamium:temp dye_current
data modify storage pandamium:temp dye_current set value {left:{text:"Unknown",color:"dark_gray"},right:{text:"Unknown",color:"dark_gray"}}
# left colour
execute store result score <current_c> variable run data get storage pandamium.db.players:io selected.entry.data.custom_dye.colors[0]
execute if score <current_c> variable matches 16711680 run data modify storage pandamium:temp dye_current.left set value {text:"Red",color:"#FF0000"}
execute if score <current_c> variable matches 16744192 run data modify storage pandamium:temp dye_current.left set value {text:"Orange",color:"#FF7F00"}
execute if score <current_c> variable matches 16776960 run data modify storage pandamium:temp dye_current.left set value {text:"Yellow",color:"#FFFF00"}
execute if score <current_c> variable matches 11599616 run data modify storage pandamium:temp dye_current.left set value {text:"Chartreuse",color:"#B0FF00"}
execute if score <current_c> variable matches 65280 run data modify storage pandamium:temp dye_current.left set value {text:"Green",color:"#00FF00"}
execute if score <current_c> variable matches 65449 run data modify storage pandamium:temp dye_current.left set value {text:"Mint",color:"#00FFA9"}
execute if score <current_c> variable matches 65535 run data modify storage pandamium:temp dye_current.left set value {text:"Cyan",color:"#00FFFF"}
execute if score <current_c> variable matches 32767 run data modify storage pandamium:temp dye_current.left set value {text:"Azure",color:"#007FFF"}
execute if score <current_c> variable matches 255 run data modify storage pandamium:temp dye_current.left set value {text:"Blue",color:"#0000FF"}
execute if score <current_c> variable matches 9896191 run data modify storage pandamium:temp dye_current.left set value {text:"Violet",color:"#9700FF"}
execute if score <current_c> variable matches 16711935 run data modify storage pandamium:temp dye_current.left set value {text:"Magenta",color:"#FF00FF"}
execute if score <current_c> variable matches 16711807 run data modify storage pandamium:temp dye_current.left set value {text:"Rose",color:"#FF007F"}
execute if score <current_c> variable matches 835571 run data modify storage pandamium:temp dye_current.left set value {text:"Grey",color:"#7F7F7F"}
execute if score <current_c> variable matches 8323072 run data modify storage pandamium:temp dye_current.left set value {text:"Dark Red",color:"#7F0000"}
execute if score <current_c> variable matches 8339200 run data modify storage pandamium:temp dye_current.left set value {text:"Dark Orange",color:"#7F3F00"}
execute if score <current_c> variable matches 8355584 run data modify storage pandamium:temp dye_current.left set value {text:"Dark Yellow",color:"#7F7F00"}
execute if score <current_c> variable matches 579680 run data modify storage pandamium:temp dye_current.left set value {text:"Dark Chartreuse",color:"#587F00"}
execute if score <current_c> variable matches 32512 run data modify storage pandamium:temp dye_current.left set value {text:"Dark Green",color:"#007F00"}
execute if score <current_c> variable matches 32596 run data modify storage pandamium:temp dye_current.left set value {text:"Dark Mint",color:"#007F54"}
execute if score <current_c> variable matches 32639 run data modify storage pandamium:temp dye_current.left set value {text:"Dark Cyan",color:"#007F7F"}
execute if score <current_c> variable matches 16255 run data modify storage pandamium:temp dye_current.left set value {text:"Dark Azure",color:"#003F7F"}
execute if score <current_c> variable matches 127 run data modify storage pandamium:temp dye_current.left set value {text:"Dark Blue",color:"#00007F"}
execute if score <current_c> variable matches 4915327 run data modify storage pandamium:temp dye_current.left set value {text:"Dark Violet",color:"#4B007F"}
execute if score <current_c> variable matches 8323199 run data modify storage pandamium:temp dye_current.left set value {text:"Dark Magenta",color:"#7F007F"}
execute if score <current_c> variable matches 8323135 run data modify storage pandamium:temp dye_current.left set value {text:"Dark Rose",color:"#7F003F"}
execute if score <current_c> variable matches 4144959 run data modify storage pandamium:temp dye_current.left set value {text:"Dark Grey",color:"#3F3F3F"}
execute if score <current_c> variable matches 16744319 run data modify storage pandamium:temp dye_current.left set value {text:"Light Red",color:"#FF7F7F"}
execute if score <current_c> variable matches 16760703 run data modify storage pandamium:temp dye_current.left set value {text:"Light Orange",color:"#FFBF7F"}
execute if score <current_c> variable matches 16777087 run data modify storage pandamium:temp dye_current.left set value {text:"Light Yellow",color:"#FFFF7F"}
execute if score <current_c> variable matches 14155647 run data modify storage pandamium:temp dye_current.left set value {text:"Light Chartreuse",color:"#D7FF7F"}
execute if score <current_c> variable matches 8388479 run data modify storage pandamium:temp dye_current.left set value {text:"Light Green",color:"#7FFF7F"}
execute if score <current_c> variable matches 8388564 run data modify storage pandamium:temp dye_current.left set value {text:"Light Mint",color:"#7FFFD4"}
execute if score <current_c> variable matches 8388607 run data modify storage pandamium:temp dye_current.left set value {text:"Light Cyan",color:"#7FFFFF"}
execute if score <current_c> variable matches 8372223 run data modify storage pandamium:temp dye_current.left set value {text:"Light Azure",color:"#7FBFFF"}
execute if score <current_c> variable matches 8355839 run data modify storage pandamium:temp dye_current.left set value {text:"Light Blue",color:"#7F7FFF"}
execute if score <current_c> variable matches 13336575 run data modify storage pandamium:temp dye_current.left set value {text:"Light Violet",color:"#CB7FFF"}
execute if score <current_c> variable matches 16744447 run data modify storage pandamium:temp dye_current.left set value {text:"Light Magenta",color:"#FF7FFF"}
execute if score <current_c> variable matches 16744383 run data modify storage pandamium:temp dye_current.left set value {text:"Light Rose",color:"#FF7FBF"}
execute if score <current_c> variable matches 12566463 run data modify storage pandamium:temp dye_current.left set value {text:"Light Grey",color:"#BFBF"}
execute if score <current_c> variable matches 0 run data modify storage pandamium:temp dye_current.left set value {text:"Black",color:"#1F1F1F"}
execute if score <current_c> variable matches 16777215 run data modify storage pandamium:temp dye_current.left set value {text:"White",color:"#FFFFFF"}
execute if score <current_c> variable matches 9330237 run data modify storage pandamium:temp dye_current.left set value {text:"Brown",color:"#8E5E3D"}
execute if score <current_c> variable matches 4795416 run data modify storage pandamium:temp dye_current.left set value {text:"Dark Brown",color:"#492C18"}
execute if score <current_c> variable matches 12751473 run data modify storage pandamium:temp dye_current.left set value {text:"Light Brown",color:"#C29271"}
# right colour (gradient only)
execute store result score <current_c> variable run data get storage pandamium.db.players:io selected.entry.data.custom_dye.colors[1]
execute if score <current_c> variable matches 16711680 run data modify storage pandamium:temp dye_current.right set value {text:"Red",color:"#FF0000"}
execute if score <current_c> variable matches 16744192 run data modify storage pandamium:temp dye_current.right set value {text:"Orange",color:"#FF7F00"}
execute if score <current_c> variable matches 16776960 run data modify storage pandamium:temp dye_current.right set value {text:"Yellow",color:"#FFFF00"}
execute if score <current_c> variable matches 11599616 run data modify storage pandamium:temp dye_current.right set value {text:"Chartreuse",color:"#B0FF00"}
execute if score <current_c> variable matches 65280 run data modify storage pandamium:temp dye_current.right set value {text:"Green",color:"#00FF00"}
execute if score <current_c> variable matches 65449 run data modify storage pandamium:temp dye_current.right set value {text:"Mint",color:"#00FFA9"}
execute if score <current_c> variable matches 65535 run data modify storage pandamium:temp dye_current.right set value {text:"Cyan",color:"#00FFFF"}
execute if score <current_c> variable matches 32767 run data modify storage pandamium:temp dye_current.right set value {text:"Azure",color:"#007FFF"}
execute if score <current_c> variable matches 255 run data modify storage pandamium:temp dye_current.right set value {text:"Blue",color:"#0000FF"}
execute if score <current_c> variable matches 9896191 run data modify storage pandamium:temp dye_current.right set value {text:"Violet",color:"#9700FF"}
execute if score <current_c> variable matches 16711935 run data modify storage pandamium:temp dye_current.right set value {text:"Magenta",color:"#FF00FF"}
execute if score <current_c> variable matches 16711807 run data modify storage pandamium:temp dye_current.right set value {text:"Rose",color:"#FF007F"}
execute if score <current_c> variable matches 835571 run data modify storage pandamium:temp dye_current.right set value {text:"Grey",color:"#7F7F7F"}
execute if score <current_c> variable matches 8323072 run data modify storage pandamium:temp dye_current.right set value {text:"Dark Red",color:"#7F0000"}
execute if score <current_c> variable matches 8339200 run data modify storage pandamium:temp dye_current.right set value {text:"Dark Orange",color:"#7F3F00"}
execute if score <current_c> variable matches 8355584 run data modify storage pandamium:temp dye_current.right set value {text:"Dark Yellow",color:"#7F7F00"}
execute if score <current_c> variable matches 579680 run data modify storage pandamium:temp dye_current.right set value {text:"Dark Chartreuse",color:"#587F00"}
execute if score <current_c> variable matches 32512 run data modify storage pandamium:temp dye_current.right set value {text:"Dark Green",color:"#007F00"}
execute if score <current_c> variable matches 32596 run data modify storage pandamium:temp dye_current.right set value {text:"Dark Mint",color:"#007F54"}
execute if score <current_c> variable matches 32639 run data modify storage pandamium:temp dye_current.right set value {text:"Dark Cyan",color:"#007F7F"}
execute if score <current_c> variable matches 16255 run data modify storage pandamium:temp dye_current.right set value {text:"Dark Azure",color:"#003F7F"}
execute if score <current_c> variable matches 127 run data modify storage pandamium:temp dye_current.right set value {text:"Dark Blue",color:"#00007F"}
execute if score <current_c> variable matches 4915327 run data modify storage pandamium:temp dye_current.right set value {text:"Dark Violet",color:"#4B007F"}
execute if score <current_c> variable matches 8323199 run data modify storage pandamium:temp dye_current.right set value {text:"Dark Magenta",color:"#7F007F"}
execute if score <current_c> variable matches 8323135 run data modify storage pandamium:temp dye_current.right set value {text:"Dark Rose",color:"#7F003F"}
execute if score <current_c> variable matches 4144959 run data modify storage pandamium:temp dye_current.right set value {text:"Dark Grey",color:"#3F3F3F"}
execute if score <current_c> variable matches 16744319 run data modify storage pandamium:temp dye_current.right set value {text:"Light Red",color:"#FF7F7F"}
execute if score <current_c> variable matches 16760703 run data modify storage pandamium:temp dye_current.right set value {text:"Light Orange",color:"#FFBF7F"}
execute if score <current_c> variable matches 16777087 run data modify storage pandamium:temp dye_current.right set value {text:"Light Yellow",color:"#FFFF7F"}
execute if score <current_c> variable matches 14155647 run data modify storage pandamium:temp dye_current.right set value {text:"Light Chartreuse",color:"#D7FF7F"}
execute if score <current_c> variable matches 8388479 run data modify storage pandamium:temp dye_current.right set value {text:"Light Green",color:"#7FFF7F"}
execute if score <current_c> variable matches 8388564 run data modify storage pandamium:temp dye_current.right set value {text:"Light Mint",color:"#7FFFD4"}
execute if score <current_c> variable matches 8388607 run data modify storage pandamium:temp dye_current.right set value {text:"Light Cyan",color:"#7FFFFF"}
execute if score <current_c> variable matches 8372223 run data modify storage pandamium:temp dye_current.right set value {text:"Light Azure",color:"#7FBFFF"}
execute if score <current_c> variable matches 8355839 run data modify storage pandamium:temp dye_current.right set value {text:"Light Blue",color:"#7F7FFF"}
execute if score <current_c> variable matches 13336575 run data modify storage pandamium:temp dye_current.right set value {text:"Light Violet",color:"#CB7FFF"}
execute if score <current_c> variable matches 16744447 run data modify storage pandamium:temp dye_current.right set value {text:"Light Magenta",color:"#FF7FFF"}
execute if score <current_c> variable matches 16744383 run data modify storage pandamium:temp dye_current.right set value {text:"Light Rose",color:"#FF7FBF"}
execute if score <current_c> variable matches 12566463 run data modify storage pandamium:temp dye_current.right set value {text:"Light Grey",color:"#BFBF"}
execute if score <current_c> variable matches 0 run data modify storage pandamium:temp dye_current.right set value {text:"Black",color:"#1F1F1F"}
execute if score <current_c> variable matches 16777215 run data modify storage pandamium:temp dye_current.right set value {text:"White",color:"#FFFFFF"}
execute if score <current_c> variable matches 9330237 run data modify storage pandamium:temp dye_current.right set value {text:"Brown",color:"#8E5E3D"}
execute if score <current_c> variable matches 4795416 run data modify storage pandamium:temp dye_current.right set value {text:"Dark Brown",color:"#492C18"}
execute if score <current_c> variable matches 12751473 run data modify storage pandamium:temp dye_current.right set value {text:"Light Brown",color:"#C29271"}
