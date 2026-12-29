# Menu-open feedback: a wax_off/end_rod burst around the armour stand being posed. Both the dialog
# (dialog/open) and the chat menu (print_menu) call this right after the target was raycast.
# The target's UUID lives in pandamium:temp pose.dialog_nbt.UUID; we re-raycast-free by matching
# the stand with that UUID via an execute-if-entity on a stored UUID string. Simpler and robust:
# the caller guarantees the player is looking at the stand, so run the burst from the player's
# view ray target using the same armour_stand raycast result — but to avoid a second raycast the
# burst plays around the stand matched by UUID (stored as int array, matched with NBT filter).
execute if data storage pandamium:temp pose.dialog_nbt.UUID run function pandamium:impl/pose/menu_open_fx
