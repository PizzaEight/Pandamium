# Arguments: ns, path. Outputs <shadow.has>, <shadow.argb>, <shadow.alpha>, <shadow.q>, <shadow.rgb>. Absent -> alpha 255.
scoreboard players set <shadow.has> variable 0
scoreboard players set <shadow.argb> variable 0
scoreboard players set <shadow.alpha> variable 255
scoreboard players set <shadow.q> variable 0
scoreboard players set <shadow.rgb> variable 0
$execute store success score <shadow.has> variable store result score <shadow.argb> variable run data get storage $(ns) $(path)
execute if score <shadow.has> variable matches 1 run function pandamium:impl/font/apply_style/shadow/extract_alpha
execute if score <shadow.has> variable matches 1 run scoreboard players operation <shadow.tmp> variable = <shadow.q> variable
execute if score <shadow.has> variable matches 1 run scoreboard players operation <shadow.tmp> variable *= #16777216 constant
execute if score <shadow.has> variable matches 1 run scoreboard players operation <shadow.rgb> variable = <shadow.argb> variable
execute if score <shadow.has> variable matches 1 run scoreboard players operation <shadow.rgb> variable -= <shadow.tmp> variable