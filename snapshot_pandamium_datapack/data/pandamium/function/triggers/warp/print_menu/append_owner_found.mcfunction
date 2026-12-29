# Appends the viewer's own warp button to the main menu.
# Computes plain_name from the warp name (if any) and stores it on the entry.
# Tooltip: Warp Slot: 1, Position + Dimension (unless hide_coordinates), ID (plain_name, only if named).

# Migration: ensure hour_id exists on existing warps
execute unless data storage pandamium:temp warp_entry.hour_id run data modify storage pandamium:temp warp_entry.hour_id set value 0
$data modify storage pandamium:global player_warps[{owner:$(owner)}].hour_id set from storage pandamium:temp warp_entry.hour_id

# Compute plain_name from the warp name segments (same pipeline as homes).
# ensure/dup_find is the single source of truth and already stores the correct
# value (base name, or "<name>-2"/"-3"... on collision). Only BACKFILL a missing
# stored value here (legacy warps); never overwrite an existing one, or the
# duplicate suffix would be wiped every time the menu opens.
data modify storage pandamium:temp namehome_plain.segments set value []
execute if data storage pandamium:temp warp_entry.name[0] run data modify storage pandamium:temp namehome_plain.segments set from storage pandamium:temp warp_entry.name
data modify storage pandamium:temp namehome_plain.result set value []
function pandamium:triggers/namehome/edit/plain_segment_loop
data modify storage do:io input set from storage pandamium:temp namehome_plain.result
function do:str/join
data modify storage do:io input set from storage do:io output
function do:str/alphanumeric
data modify storage pandamium:temp warp_base_plain set from storage do:io output
$execute unless data storage pandamium:global player_warps[{owner:$(owner)}].plain_name run data modify storage pandamium:global player_warps[{owner:$(owner)}].plain_name set from storage pandamium:temp warp_base_plain
data remove storage pandamium:temp namehome_plain

# Convert warp position doubles to integer scores for clean display
execute store result score <warp_x> variable run data get storage pandamium:temp warp_entry.pos[0]
execute store result score <warp_y> variable run data get storage pandamium:temp warp_entry.pos[1]
execute store result score <warp_z> variable run data get storage pandamium:temp warp_entry.pos[2]

# Resolve warp dimension string to display name (warps store pos[3] as a string like "minecraft:overworld")
data modify storage pandamium:temp arguments.dimension set from storage pandamium:temp warp_entry.pos[3]
function pandamium:utils/get/dimension_name/from_string_id with storage pandamium:temp arguments

# Append the dialog action with empty tooltip (built below)
data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions append value {label:[],tooltip:[],action:{type:"minecraft:run_command",command:"trigger warp set 2"}}

# Label: warp name (or unnamed). The name's own leading "" style-reset sentinel must be
# preserved, so copy the FULL first group (name[0] = [""]) plus the segments (name[][]).
execute if data storage pandamium:temp warp_entry.name[1] run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions[-1].label append from storage pandamium:temp warp_entry.name[0]
execute if data storage pandamium:temp warp_entry.name[1] run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions[-1].label append from storage pandamium:temp warp_entry.name[][]
execute unless data storage pandamium:temp warp_entry.name[1] run function pandamium:triggers/warp/print_menu/append_unnamed_label

# Build tooltip in temp storage (mirrors homes entry.mcfunction)
data modify storage pandamium:local functions."pandamium:triggers/warp/*".tooltip set value []
data modify storage pandamium:local functions."pandamium:triggers/warp/*".tooltip append value ["Warp Slot: ",{text:"1"}]

# Position + Dimension (only if hide_coordinates is not set)
execute unless score @s hide_coordinates matches 1 run data modify storage pandamium:local functions."pandamium:triggers/warp/*".tooltip append value ["Position: ",{score:{name:"<warp_x>",objective:"variable"}},{text:" "},{score:{name:"<warp_y>",objective:"variable"}},{text:" "},{score:{name:"<warp_z>",objective:"variable"}}]
execute unless score @s hide_coordinates matches 1 run data modify storage pandamium:local functions."pandamium:triggers/warp/*".tooltip append value ["Dimension: ",{storage:"pandamium:temp",nbt:"dimension_name",interpret:true}]

# ID (plain_name, only if warp has a custom name). Duplicate warps already carry their
# -2/-3/... suffix IN the stored plain_name (impl/warp_triggers/ensure/dup_find).
execute if data storage pandamium:temp warp_entry.name[1] run data modify storage pandamium:local functions."pandamium:triggers/warp/*".tooltip append value ["ID: ",{storage:"pandamium:temp",nbt:"warp_entry.plain_name",interpret:true}]

# Resolve tooltip text components into strings
function pandamium:utils/resolve_text_component {text_component:{color:"dark_gray",storage:"pandamium:local",nbt:'functions."pandamium:triggers/warp/*".tooltip[]',interpret:true,separator:"\n"},write_to:'storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions[-1].tooltip'}

# Description (appended after the standard info, if any)
function pandamium:triggers/warp/description/ensure_sentinel with storage pandamium:temp warp
execute if data storage pandamium:temp warp_entry.description[1] run data modify storage pandamium:local functions."pandamium:triggers/warp/*".dialog.actions[-1].tooltip append from storage pandamium:temp warp_entry.description[][]