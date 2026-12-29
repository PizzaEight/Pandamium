# Recolors green-inherited name segments of the teleport feedback to white.
# Every styled name already carries an explicit color (solid hex, gradient, rainbow).
# The only segments that render green are those WITHOUT a color key (they inherit the
# surrounding green wrapper). So: for each segment, if it has no color, set color white.
# Loop over all segments via macro index.
scoreboard players set <warp.fb_i> variable 0
execute store result score <warp.fb_n> variable run data get storage pandamium:temp warp_name_display[1][0].extra
execute store result storage pandamium:temp warp_fb_next.index int 1 run scoreboard players get <warp.fb_i> variable
function pandamium:triggers/warp/teleport/feedback_recolor_loop with storage pandamium:temp warp_fb_next
