# arguments: year, month, day, hour, minute, second
# returns: datetime_id
$scoreboard players set <year> variable $(year)
$scoreboard players set <month> variable $(month)
$scoreboard players set <day> variable $(day)
$scoreboard players set <hour> variable $(hour)
$scoreboard players set <minute> variable $(minute)
$scoreboard players set <second> variable $(second)
# hour_id = (((year-2000)*12+month-1)*31+day-1)*24+hour
scoreboard players operation <hour_id> variable = <year> variable
scoreboard players remove <hour_id> variable 2000
scoreboard players operation <hour_id> variable *= #12 constant
scoreboard players operation <hour_id> variable += <month> variable
scoreboard players remove <hour_id> variable 1
scoreboard players operation <hour_id> variable *= #31 constant
scoreboard players operation <hour_id> variable += <day> variable
scoreboard players remove <hour_id> variable 1
scoreboard players operation <hour_id> variable *= #24 constant
scoreboard players operation <hour_id> variable += <hour> variable
# datetime_id = (hour_id*60+minute)*60+second
scoreboard players operation <datetime_id> variable = <hour_id> variable
scoreboard players operation <datetime_id> variable *= #60 constant
scoreboard players operation <datetime_id> variable += <minute> variable
scoreboard players operation <datetime_id> variable *= #60 constant
scoreboard players operation <datetime_id> variable += <second> variable
tellraw @s [{score:{name:"<year>",objective:"variable"}},"-",{score:{name:"<month>",objective:"variable"}},"-",{score:{name:"<day>",objective:"variable"}}," @ ",{score:{name:"<hour>",objective:"variable"}},":",{score:{name:"<minute>",objective:"variable"}},":",{score:{name:"<second>",objective:"variable"}},{text:" (",color:"gray"},{score:{name:"<datetime_id>",objective:"variable"},color:"aqua"},{text:")",color:"gray"}]
