# Writes the picked palette colour (pandamium:temp colour.rgb) to the line's shadow colour using the line's current opacity.
execute store result score <red> variable run data get storage pandamium:temp colour.rgb[0]
execute store result score <green> variable run data get storage pandamium:temp colour.rgb[1]
execute store result score <blue> variable run data get storage pandamium:temp colour.rgb[2]
function pandamium:impl/font/apply_style/shadow/compose_rgb
function pandamium:impl/font/apply_style/shadow/set {ns:"pandamium:text",path:"result.shadow_color"}
return 1