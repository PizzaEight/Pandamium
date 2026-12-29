function do:text/flatten
function do:str/chars
execute store result score <max_index> variable if data storage do:io output[]
scoreboard players remove <max_index> variable 1
execute if score @s font.color_target matches 1 run function pandamium:impl/font/apply_style/shadow/get {ns:"pandamium:text",path:"result.shadow_color"}
# Dialog: flag <returned> so callers stop before a rebuild would overwrite the notice, then show the
# warning in-dialog, routed to whichever font dialog is open; chat keeps the tellraw below.
execute if score <max_index> variable matches ..-1 if score @s font.dialog_active matches 1 run scoreboard players set <returned> variable 1
execute if score <max_index> variable matches ..-1 if score @s font.dialog_active matches 1 if score @s font.dialog_source matches 2 run return run function pandamium:triggers/font_dialog/sign_warning {text:"String is too short!"}
execute if score <max_index> variable matches ..-1 if score @s font.dialog_active matches 1 run return run function pandamium:triggers/font_dialog/item_warning {text:"String is too short!"}
execute if score <max_index> variable matches ..-1 run return run execute store success score <returned> variable run tellraw @s [{text:"[Font]",color:"dark_red"},{text:" String is too short!",color:"red",hover_event:{action:"show_text",value:[{text:"Failed to apply gradient to ",color:"red"},{storage:"pandamium:temp",nbt:"text",interpret:true}]}}]
execute if score <max_index> variable matches 50.. if score @s font.dialog_active matches 1 run scoreboard players set <returned> variable 1
execute if score <max_index> variable matches 50.. if score @s font.dialog_active matches 1 if score @s font.dialog_source matches 2 run return run function pandamium:triggers/font_dialog/sign_warning {text:"String is too long! As a lag prevention measure, the maximum string length for applying a gradient is 50 characters."}
execute if score <max_index> variable matches 50.. if score @s font.dialog_active matches 1 run return run function pandamium:triggers/font_dialog/item_warning {text:"String is too long! As a lag prevention measure, the maximum string length for applying a gradient is 50 characters."}
execute if score <max_index> variable matches 50.. run return run execute store success score <returned> variable run tellraw @s [{text:"[Font]",color:"dark_red"},{text:" String is too long! As a lag prevention measure, the maximum string length for applying a gradient is 50 characters.",color:"red",hover_event:{action:"show_text",value:[{text:"Failed to apply gradient to ",color:"red"},{storage:"pandamium:temp",nbt:"text",interpret:true}]}}]
execute if score <max_index> variable matches 0 run return run function pandamium:impl/font/custom_styles/rainbow/single_character_exception
# else, iterate
data modify storage pandamium:local functions."pandamium:impl/font/*".text set from storage pandamium:text result
data remove storage pandamium:local functions."pandamium:impl/font/*".text.text
data remove storage pandamium:local functions."pandamium:impl/font/*".text.extra
execute unless score @s font.color_target matches 1 run data remove storage pandamium:local functions."pandamium:impl/font/*".text.color
# Preserve any per-character data of the opposite style across the rebuild.
data remove storage pandamium:temp font_saved_extra
execute if data storage pandamium:text result.extra[0] run data modify storage pandamium:temp font_saved_extra set from storage pandamium:text result.extra
data remove storage pandamium:text result.text
data remove storage pandamium:text result.extra
scoreboard players set <index> variable 0
function pandamium:impl/font/custom_styles/rainbow/loop
data modify storage pandamium:text result merge from storage pandamium:local functions."pandamium:impl/font/*".text
data modify storage pandamium:text result merge from storage pandamium:text result.extra[0]
data remove storage pandamium:text result.extra[0]
execute if score @s font.color_target matches 0 run function pandamium:impl/font/apply_style/preserve/restore {field:"shadow_color"}
execute if score @s font.color_target matches 1 run function pandamium:impl/font/apply_style/preserve/restore {field:"color"}
return 1
