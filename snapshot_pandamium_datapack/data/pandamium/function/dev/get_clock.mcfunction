# reports the current server clock date and datetime_id
function pandamium:utils/datetime/get_current_datetime_id
function pandamium:utils/datetime/decompose_datetime_id
tellraw @s [{score:{name:"<year>",objective:"variable"}},"-",{score:{name:"<month>",objective:"variable"}},"-",{score:{name:"<day>",objective:"variable"}}," @ ",{score:{name:"<hour>",objective:"variable"}},":",{score:{name:"<minute>",objective:"variable"}},":",{score:{name:"<second>",objective:"variable"}},{text:" (",color:"gray"},{score:{name:"<datetime_id>",objective:"variable"},color:"aqua"},{text:")",color:"gray"}]
