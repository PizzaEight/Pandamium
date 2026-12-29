# arguments: type
# get username
function pandamium:utils/get/username
data modify storage pandamium:local function."pandamium:triggers/particles/*".username set from storage pandamium:temp username
# removal option
execute if score @s particles matches -999 unless score @s particles_data.trail.type matches 1.. unless score @s font.dialog_active matches 1 run return run tellraw @s [{text:"",color:"red"},{text:"[Particles]",color:"dark_red"},{text:" You don't have a trail enabled!"}]
execute if score @s particles matches -999 run scoreboard players reset @s particles_data.trail.type
execute if score @s particles matches -999 run function pandamium:impl/database/cache/modify/remove_movement_trail_entry/main with storage pandamium:local function."pandamium:triggers/particles/*"
execute if score @s particles matches -999 run function pandamium:utils/database/players/load/self
execute if score @s particles matches -999 run data remove storage pandamium.db.players:io selected.entry.data.particles.trail
execute if score @s particles matches -999 unless data storage pandamium.db.players:io selected.entry.data.particles.damage run data remove storage pandamium.db.players:io selected.entry.data.particles
execute if score @s particles matches -999 run function pandamium:utils/database/players/save
execute if score @s particles matches -999 unless score @s font.dialog_active matches 1 run return run tellraw @s [{text:"",color:"green"},{text:"[Particles]",color:"dark_green"},{text:" Disabled",color:"aqua"}," your trail!"]
# restrictions (non-disable only)
# Rank-gated trails (-92..-97, the Rank Banners): chat picks get a tellraw warning and
# dialog picks get a warning notice (rank_warning, which flags <particles.rank_denied> so
# logic does not rebuild the dialog over it). Both return before anything is applied.
$execute unless score @s particles matches -999 unless data storage pandamium:dictionary movement_trail_types."$(type)" if score @s font.dialog_active matches 1 run return run function pandamium:triggers/particles/change_particle/rank_warning {text:"That is not a valid option!"}
$execute unless score @s particles matches -999 unless data storage pandamium:dictionary movement_trail_types."$(type)" unless score @s font.dialog_active matches 1 run return run tellraw @s [{text:"[Particles]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
execute unless score @s particles matches -999 if score @s particles matches -92 unless predicate pandamium:player/min_staff_perms/helper if score @s font.dialog_active matches 1 run return run function pandamium:triggers/particles/change_particle/rank_warning {text:"You must be Helper or above to use the Helper Shield trail!"}
execute unless score @s particles matches -999 if score @s particles matches -92 unless predicate pandamium:player/min_staff_perms/helper unless score @s font.dialog_active matches 1 run return run tellraw @s [{text:"[Particles]",color:"dark_red"},{text:" You are not Helper!",color:"red"},{text:" The Helper Shield trail requires Helper rank or above.",color:"red"}]
execute unless score @s particles matches -999 if score @s particles matches -93 unless predicate pandamium:player/min_staff_perms/moderator if score @s font.dialog_active matches 1 run return run function pandamium:triggers/particles/change_particle/rank_warning {text:"You must be Moderator or above to use the Moderator Shield trail!"}
execute unless score @s particles matches -999 if score @s particles matches -93 unless predicate pandamium:player/min_staff_perms/moderator unless score @s font.dialog_active matches 1 run return run tellraw @s [{text:"[Particles]",color:"dark_red"},{text:" You are not Moderator!",color:"red"},{text:" The Moderator Shield trail requires Moderator rank or above.",color:"red"}]
execute unless score @s particles matches -999 if score @s particles matches -94 unless predicate pandamium:player/min_staff_perms/senior_moderator if score @s font.dialog_active matches 1 run return run function pandamium:triggers/particles/change_particle/rank_warning {text:"You must be Sr. Moderator or above to use the Sr. Mod Shield trail!"}
execute unless score @s particles matches -999 if score @s particles matches -94 unless predicate pandamium:player/min_staff_perms/senior_moderator unless score @s font.dialog_active matches 1 run return run tellraw @s [{text:"[Particles]",color:"dark_red"},{text:" You are not a Sr. Moderator!",color:"red"},{text:" The Sr. Mod Shield trail requires Sr. Moderator rank or above.",color:"red"}]
execute unless score @s particles matches -999 if score @s particles matches -95 unless predicate pandamium:player/min_staff_perms/admin if score @s font.dialog_active matches 1 run return run function pandamium:triggers/particles/change_particle/rank_warning {text:"You must be Admin or above to use the Admin Shield trail!"}
execute unless score @s particles matches -999 if score @s particles matches -95 unless predicate pandamium:player/min_staff_perms/admin unless score @s font.dialog_active matches 1 run return run tellraw @s [{text:"[Particles]",color:"dark_red"},{text:" You are not an Admin!",color:"red"},{text:" The Admin Shield trail requires Admin rank or above.",color:"red"}]
execute unless score @s particles matches -999 if score @s particles matches -96 unless predicate pandamium:player/min_staff_perms/owner if score @s font.dialog_active matches 1 run return run function pandamium:triggers/particles/change_particle/rank_warning {text:"You must be Owner to use the Owner Shield trail!"}
execute unless score @s particles matches -999 if score @s particles matches -96 unless predicate pandamium:player/min_staff_perms/owner unless score @s font.dialog_active matches 1 run return run tellraw @s [{text:"[Particles]",color:"dark_red"},{text:" You are not an Owner!",color:"red"},{text:" The Owner Shield trail requires Owner rank.",color:"red"}]
execute unless score @s particles matches -999 if score @s particles matches -97 unless score @s vip_rank matches 1 if score @s font.dialog_active matches 1 run return run function pandamium:triggers/particles/change_particle/rank_warning {text:"You must be VIP to use the VIP Gem trail!"}
execute unless score @s particles matches -999 if score @s particles matches -97 unless score @s vip_rank matches 1 unless score @s font.dialog_active matches 1 run return run tellraw @s [{text:"[Particles]",color:"dark_red"},{text:" You are not a VIP!",color:"red"},{text:" The VIP Gem trail requires VIP rank.",color:"red"}]
execute unless score @s particles matches -999 run function pandamium:impl/database/cache/modify/add_movement_trail_entry/main with storage pandamium:local function."pandamium:triggers/particles/*"
execute unless score @s particles matches -999 run function pandamium:utils/database/players/load/self
execute unless score @s particles matches -999 run data remove storage pandamium.db.players:io selected.entry.data.particles.trail
execute unless score @s particles matches -999 run scoreboard players operation @s particles_data.trail.type = @s particles
execute unless score @s particles matches -999 run execute store result storage pandamium.db.players:io selected.entry.data.particles.trail.type short 1 run scoreboard players operation @s particles_data.trail.type *= #-1 constant
execute unless score @s particles matches -999 run function pandamium:utils/database/players/save
# feedback
execute unless score @s font.dialog_active matches 1 run tellraw @s [{text:"",color:"green"},{text:"[Particles]",color:"dark_green"}," Set ",{text:"trail particles",color:"aqua"}," to ",{text:"",color:"aqua",extra:[{nbt:"movement_trail_types.$(type).name",storage:"pandamium:dictionary",interpret:true}]},"!"]
