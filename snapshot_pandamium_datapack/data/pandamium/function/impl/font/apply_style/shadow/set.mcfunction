# Arguments: ns, path. Writes <shadow.alpha> and <shadow.rgb> to $(ns) $(path) as a signed ARGB int.
scoreboard players operation <shadow.argb> variable = <shadow.alpha> variable
scoreboard players operation <shadow.argb> variable *= #16777216 constant
scoreboard players operation <shadow.argb> variable += <shadow.rgb> variable
$execute store result storage $(ns) $(path) int 1 run scoreboard players get <shadow.argb> variable