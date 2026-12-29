# Dialog-surface handler for the dye trigger: mirrors the chat menu actions, then rebuilds the dialog.
# Called from dye/logic while font.dialog_active matches 1; unmatched scores fall through (return 0).
# Animated dye type picks (Rainbow/Health/Biome): same as the chat -99..-1 handler.
scoreboard players set <chosen_type> variable 0
execute at @s if score @s dye matches -9002..-9001 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute at @s if score @s dye matches -299..-101 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute at @s if score @s dye matches -99..-1 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute if score @s dye matches -99..-1 run scoreboard players operation <chosen_type> variable -= @s dye
execute if score @s dye matches -99..-1 if score <chosen_type> variable matches 4..5 run return run function pandamium:triggers/font_dialog/dye_warning {text:"That is not a valid option!"}
execute if score <chosen_type> variable matches 1..3 run function pandamium:triggers/dye/change_type
execute if score <chosen_type> variable matches 1..3 run return run function pandamium:triggers/dye/dialog/build
execute if score @s dye matches -9001 run scoreboard players set @s font.dialog_mode 0
execute if score @s dye matches -9002 run scoreboard players set @s font.dialog_mode 1
execute if score @s dye matches -9002..-9001 run scoreboard players set @s font.dialog_grad_pick 0
execute if score @s dye matches -9002..-9001 run scoreboard players reset @s font.gradient.left_colour
execute if score @s dye matches -9002..-9001 run return run function pandamium:triggers/dye/dialog/build
execute if score @s dye matches -199..-101 if score @s font.dialog_mode matches 1 run scoreboard players set <colour> variable -100
execute if score @s dye matches -199..-101 if score @s font.dialog_mode matches 1 run scoreboard players operation <colour> variable -= @s dye
execute if score @s dye matches -199..-101 if score @s font.dialog_mode matches 1 run function pandamium:impl/font/get_colour
execute if score @s dye matches -199..-101 if score @s font.dialog_mode matches 1 if score <valid_option> variable matches 0 run return run function pandamium:triggers/font_dialog/dye_warning {text:"That is not a valid option!"}
execute if score @s dye matches -199..-101 if score @s font.dialog_mode matches 1 run scoreboard players operation @s custom_dye.gradient.left_color_id = <colour> variable
execute if score @s dye matches -199..-101 if score @s font.dialog_mode matches 1 run scoreboard players set @s font.dialog_grad_pick 1
execute if score @s dye matches -199..-101 if score @s font.dialog_mode matches 1 run return run function pandamium:triggers/dye/dialog/build
execute if score @s dye matches -299..-201 if score @s font.dialog_mode matches 1 run function pandamium:triggers/dye/set_type/gradient
execute if score @s dye matches -299..-201 if score @s font.dialog_mode matches 1 run scoreboard players set @s font.dialog_grad_pick 0
execute if score @s dye matches -299..-201 if score @s font.dialog_mode matches 1 run return run function pandamium:triggers/dye/dialog/build
execute if score @s dye matches -199..-101 if score @s font.dialog_mode matches 0 run scoreboard players remove @s dye 200
execute if score @s dye matches -399..-301 run function pandamium:triggers/dye/set_type/fixed
execute if score @s dye matches -399..-301 run return run function pandamium:triggers/dye/dialog/build
# Cycling On/Off footer button: resolve the cycle here (dye/toggle's own -403 resolution is a no-op
# legacy path), then run the toggle's -401/-402 branches.
execute if score @s dye matches -403 if score @s custom_dye.off matches 1 run scoreboard players set @s dye -402
execute if score @s dye matches -403 unless score @s custom_dye.off matches 1 run scoreboard players set @s dye -401
execute if score @s dye matches -403..-401 run function pandamium:triggers/dye/toggle
execute if score @s dye matches -403..-401 run return run function pandamium:triggers/dye/dialog/build
# Anything else: let the chat handlers deal with it.
return 0
