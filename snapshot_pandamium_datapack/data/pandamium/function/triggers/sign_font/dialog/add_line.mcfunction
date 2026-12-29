# Arguments: text. Appends the typed text as a new line group on the selected sign line (15 character budget).
$data modify storage pandamium:temp sign_add.text set value {text:"$(text)"}
execute if data storage pandamium:temp sign_add.text{text:""} run return run function pandamium:triggers/font_dialog/sign_warning {text:"Enter some text to add!"}
execute unless predicate pandamium:player/min_gameplay_perms/supporter run return run function pandamium:triggers/font_dialog/supporter_notice {title:"Sign Font",desc:"This command would let you change the colours and fonts of lines of text on signs!"}
execute if entity @s[gamemode=spectator] run return run function pandamium:triggers/font_dialog/sign_warning {text:"You cannot use this trigger in spectator mode!"}
execute if predicate pandamium:in_spawn unless predicate pandamium:player/min_staff_perms/moderator run return run function pandamium:triggers/font_dialog/sign_warning {text:"You cannot edit signs at spawn!"}
tag @s add source
execute anchored eyes positioned ^ ^ ^ summon snowball run function pandamium:triggers/sign_font/dialog/add_raycast
tag @s remove source