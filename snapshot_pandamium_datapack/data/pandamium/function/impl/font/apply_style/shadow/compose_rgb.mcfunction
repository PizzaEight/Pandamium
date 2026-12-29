# Sets <shadow.rgb> from the <red>/<green>/<blue> variable scores.
scoreboard players operation <shadow.rgb> variable = <red> variable
scoreboard players operation <shadow.rgb> variable *= #65536 constant
scoreboard players operation <shadow.tmp> variable = <green> variable
scoreboard players operation <shadow.tmp> variable *= #256 constant
scoreboard players operation <shadow.rgb> variable += <shadow.tmp> variable
scoreboard players operation <shadow.rgb> variable += <blue> variable