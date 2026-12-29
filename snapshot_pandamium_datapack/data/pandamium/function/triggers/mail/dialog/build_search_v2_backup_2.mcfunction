# Step 2: warp-ported dialog but keyboard keys rendered WITHOUT click events (no DB writes).
say [SEARCH-V2] STEP2 start
scoreboard players set @s font.dialog_active 1
scoreboard players reset @s mail
say [SEARCH-V2] STEP2 staged start
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog set value {type:"minecraft:multi_action",title:"Search Players",external_title:"Search Players",body:[{type:"minecraft:plain_message",contents:"Click letters to search a player",width:400}],pause:false,after_action:"none",exit_action:{label:{translate:"gui.done"},action:{type:"minecraft:run_command",command:"trigger mail set -20"}},columns:1,actions:[]}
say [SEARCH-V2] STEP2 staged done
# keyboard rows as plain white [X] components — same layout warp builds, minus click events
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"[A]",color:"white"},{text:" "},{text:"[B]",color:"white"},{text:" "},{text:"[C]",color:"white"},{text:" "},{text:"[D]",color:"white"},{text:" "},{text:"[E]",color:"white"},{text:" "},{text:"[F]",color:"white"},{text:" "},{text:"[G]",color:"white"},{text:" "},{text:"[H]",color:"white"},{text:" "},{text:"[I]",color:"white"}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"[J]",color:"white"},{text:" "},{text:"[K]",color:"white"},{text:" "},{text:"[L]",color:"white"},{text:" "},{text:"[M]",color:"white"},{text:" "},{text:"[N]",color:"white"},{text:" "},{text:"[O]",color:"white"},{text:" "},{text:"[P]",color:"white"},{text:" "},{text:"[Q]",color:"white"},{text:" "},{text:"[R]",color:"white"}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"[S]",color:"white"},{text:" "},{text:"[T]",color:"white"},{text:" "},{text:"[U]",color:"white"},{text:" "},{text:"[V]",color:"white"},{text:" "},{text:"[W]",color:"white"},{text:" "},{text:"[X]",color:"white"},{text:" "},{text:"[Y]",color:"white"},{text:" "},{text:"[Z]",color:"white"},{text:" "},{text:"[_]",color:"white"}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:""}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"[0]",color:"white"},{text:" "},{text:"[1]",color:"white"},{text:" "},{text:"[2]",color:"white"},{text:" "},{text:"[3]",color:"white"},{text:" "},{text:"[4]",color:"white"},{text:" "},{text:"[5]",color:"white"},{text:" "},{text:"[6]",color:"white"},{text:" "},{text:"[7]",color:"white"},{text:" "},{text:"[8]",color:"white"},{text:" "},{text:"[9]",color:"white"}],width:400}
data modify storage pandamium:local functions."pandamium:triggers/mail/*".dialog.body append value {type:"minecraft:plain_message",contents:[{text:"Matching players: ",color:"green"}],width:400}
say [SEARCH-V2] STEP2 keys appended
function pandamium:utils/show_dialog with storage pandamium:local functions."pandamium:triggers/mail/*"
say [SEARCH-V2] STEP2 show_dialog done
