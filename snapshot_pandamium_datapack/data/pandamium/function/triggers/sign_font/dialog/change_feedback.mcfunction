# context: as the source player at the sign, after the text on it actually changed (from at_block or
# the dialog Apply path in apply_raycast/at_sign). Plays the success sound and the edit particles.
playsound ui.cartography_table.take_result master @s
function pandamium:triggers/sign_font/dialog/particles