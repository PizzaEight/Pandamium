# Recolors one green-inherited name segment (macro: index) and recurses.
# Segments without an explicit color inherit the wrapper's green; force white.
# All index-dependent lines are $-escaped so $(index) is macro-expanded per call.
$data modify storage pandamium:temp warp_fb_seg set from storage pandamium:temp warp_name_display[1][0].extra[$(index)]
$execute unless data storage pandamium:temp warp_fb_seg.color run data modify storage pandamium:temp warp_name_display[1][0].extra[$(index)].color set value "white"
data remove storage pandamium:temp warp_fb_seg
# next segment
scoreboard players add <warp.fb_i> variable 1
execute store result storage pandamium:temp warp_fb_next.index int 1 run scoreboard players get <warp.fb_i> variable
execute if score <warp.fb_i> variable < <warp.fb_n> variable run function pandamium:triggers/warp/teleport/feedback_recolor_loop with storage pandamium:temp warp_fb_next
