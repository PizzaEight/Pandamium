# Removes the staged trusted player from the warp owner's trusted list.
# disable the removed player's dynamic warp shortcut first
data modify storage pandamium:temp warp_dis set value {}
$data modify storage pandamium:temp warp_dis.id set value $(target_id)
$data modify storage pandamium:temp warp_dis.alias set from storage pandamium:global player_warps[{owner:$(owner)}].trigger_alias
execute if data storage pandamium:temp warp_dis.alias run function pandamium:impl/warp_triggers/disable_if_staged
# remove the trusted entry by id
$execute if data storage pandamium:global player_warps[{owner:$(owner)}].trusted[{id:$(target_id)}] run data remove storage pandamium:global player_warps[{owner:$(owner)}].trusted[{id:$(target_id)}]
# refresh the trusted list (arguments.owner holds the warp owner id).
# If that was the last trusted player, the list is now empty; don't call the impl (it would
# falsely print "Target has no trusted players" after a successful removal) - confirm instead.
$execute unless data storage pandamium:global player_warps[{owner:$(owner)}].trusted[0] run return run tellraw @s [{text:"[Warp] ",color:"dark_green"},{text:" Removed the last trusted player from the warp.",color:"green"}]
# Call the impl directly: the wrapper re-decodes @s warp (now the click-event id), which
# resolves the wrong owner and falsely prints "Target has no warp set" after a valid removal.
data modify storage pandamium:temp arguments set value {}
$data modify storage pandamium:temp arguments.owner set value $(owner)
function pandamium:triggers/player_info/print_inspection_menu/warp_trusted_with_target_impl with storage pandamium:temp arguments
