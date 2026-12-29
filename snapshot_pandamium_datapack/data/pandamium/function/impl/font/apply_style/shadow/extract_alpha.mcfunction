# Inputs: <shadow.argb>. Outputs: <shadow.q> (floor division by 16777216) and <shadow.alpha> (0..255).
scoreboard players operation <shadow.q> variable = <shadow.argb> variable
scoreboard players operation <shadow.q> variable /= #16777216 constant
scoreboard players operation <shadow.rem> variable = <shadow.argb> variable
scoreboard players operation <shadow.rem> variable %= #16777216 constant
execute if score <shadow.argb> variable matches ..-1 unless score <shadow.rem> variable matches 0 run scoreboard players remove <shadow.q> variable 1
scoreboard players operation <shadow.alpha> variable = <shadow.q> variable
execute if score <shadow.q> variable matches ..-1 run scoreboard players add <shadow.alpha> variable 256