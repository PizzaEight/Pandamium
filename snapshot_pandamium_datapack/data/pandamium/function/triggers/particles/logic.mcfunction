# Dynamic exit (mirrors triggers/options): -703 Close clears (typed trails/particles opens),
# -704 Done returns to Supporter Features (supporter-dialog opens set particles.dialog_origin 1).
# First, so exits work regardless of the supporter gate below. Category pages keep their own
# Done->picker exit (set 30) and preserve the origin.
execute if score @s particles matches -703 run scoreboard players reset @s particles.dialog_origin
execute if score @s particles matches -703 run scoreboard players set @s font.dialog_active 0
execute if score @s particles matches -703 run return run dialog clear @s
execute if score @s particles matches -704 run scoreboard players reset @s particles.dialog_origin
execute if score @s particles matches -704 run scoreboard players set @s font.dialog_active 0
execute if score @s particles matches -704 run return run dialog show @s pandamium:supporter_features
# Warning surface: derive dialog-vs-chat context from this dispatch before any restriction
# checks, so a stale font.dialog_active (left by an ESC-closed dialog) cannot flip warnings
# to the wrong surface. Supporter-dialog entries (font.from_supporter 1) are dialog-context;
# fresh typed opens and chat-menu codes are chat-context; dialog clicks keep the builder flag.
execute if score @s font.from_supporter matches 1 run scoreboard players set @s font.dialog_active 1
execute if score @s particles matches 0..1 unless score @s font.from_supporter matches 1 run scoreboard players set @s font.dialog_active 0
execute if score @s particles matches 2..9 run scoreboard players set @s font.dialog_active 0
# restrictions
execute unless predicate pandamium:player/min_gameplay_perms/supporter run return run tellraw @s [{text:"[Particles]",color:"dark_red"},{storage:"pandamium:dictionary",nbt:"triggers.supporter_only_trigger",interpret:true},{text:"\n This command would let you choose trails, banners emotes, and death/hurt effects!",color:"gray"}]
# Dialog navigation: category buttons (set 10..25 -> pages 1..16), Done-in-category (set 30 ->
# picker), open picker (set 1). All normalise @s particles to 1, keeping the target page in
# particles.page, then ONE dispatch opens the dialog. The page must be computed BEFORE particles is
# normalised (the old per-range return guards were dead: after `set @s particles 1` the following
# `matches 10..25` was already false, so every category click just reopened the picker).
execute if score @s particles matches 10..25 run scoreboard players operation @s particles.page = @s particles
execute if score @s particles matches 10..25 run scoreboard players remove @s particles.page 9
execute if score @s particles matches 30 run scoreboard players set @s particles.page 0
# Bare /trigger particles (or the /trigger trails alias) lands as 0, not 1 — both open the picker.
execute if score @s particles matches 0..1 run scoreboard players set @s particles.page 0
execute if score @s particles matches 0..1 unless score @s font.from_supporter matches 1 run scoreboard players set @s particles.dialog_origin 0
execute if score @s particles matches 10..25 run scoreboard players set @s particles 1
execute if score @s particles matches 30 run scoreboard players set @s particles 1
execute if score @s particles matches 0..1 run return run function pandamium:triggers/particles/dialog/main_menu
# menu: `set 2..` keeps the chat menu and clears the dialog state so its clicks route through the
# chat handlers again.
execute if score @s particles matches 2.. run scoreboard players set @s font.dialog_active 0
execute if score @s particles matches 2..6 run scoreboard players operation @s particles.page = @s particles
execute if score @s particles matches 2.. run return run function pandamium:triggers/particles/print_menu/main
# Dialog toggle buttons: Trail While Stationary (-701) and Projectile Trail (-702). Mirrors the
# options trigger's handling (supporter gate already passed above), then rebuilds the dialog.
execute if score @s particles matches -701 store success score @s optn.trail_particles_when_stationary unless score @s optn.trail_particles_when_stationary matches 1
execute if score @s particles matches -702 store success score @s optn.do_projectile_trails unless score @s optn.do_projectile_trails matches 1
execute if score @s particles matches -702..-701 run return run function pandamium:triggers/particles/dialog/main_menu
# change
execute at @s if score @s particles matches -999..-1 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute if score @s particles matches -999..-1 store result storage pandamium:local function."pandamium:triggers/particles/*".type int -1 run scoreboard players get @s particles
execute if score @s particles matches -999..-1 run scoreboard players set <particles.rank_denied> variable 0
execute if score @s particles matches -999..-1 run function pandamium:triggers/particles/change_particle/trail with storage pandamium:local function."pandamium:triggers/particles/*"
# Rank-denied dialog pick: rank_warning already replaced the dialog with its notice - stop
# here so the rebuild below (or the chat-menu restore) cannot overwrite it.
execute if score @s particles matches -999..-1 if score <particles.rank_denied> variable matches 1 run return 0
execute if score @s particles matches -999..-1 if score @s font.dialog_active matches 1 run return run function pandamium:triggers/particles/dialog/main_menu
execute if score @s particles matches -999..-1 if score @s particles.page matches 2..6 run scoreboard players operation @s particles = @s particles.page
execute if score @s particles matches -999..-1 unless score @s particles.page matches 2..6 run scoreboard players set @s particles 2
execute if score @s particles matches 2..6 run return run function pandamium:triggers/particles/print_menu/main
execute at @s if score @s particles matches -1999..-1001 run playsound minecraft:ui.button.click ui @s ~ ~ ~ 0.25
execute if score @s particles matches -1999..-1001 run function pandamium:triggers/particles/change_particle/damage_effect
execute if score @s particles matches -1999..-1001 if score @s font.dialog_active matches 1 run return run function pandamium:triggers/particles/dialog/main_menu
execute if score @s particles matches -1999..-1001 if score @s particles.page matches 2..6 run scoreboard players operation @s particles = @s particles.page
execute if score @s particles matches -1999..-1001 unless score @s particles.page matches 2..6 run scoreboard players set @s particles 6
execute if score @s particles matches 2..6 run return run function pandamium:triggers/particles/print_menu/main
# else
execute unless score @s font.dialog_active matches 1 run tellraw @s [{text:"[Particles]",color:"dark_red"},{text:" That is not a valid option!",color:"red"}]
