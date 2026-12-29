# Arguments: i. Pops the last line group of sign_messages[$(i)] and tracks whether something was removed.
$function pandamium:impl/font/segment/count {ns:"pandamium:temp",path:"sign_messages[$(i)]"}
scoreboard players operation <segment.before> variable = <segment.lines> variable
$function pandamium:impl/font/segment/remove_last {ns:"pandamium:temp",path:"sign_messages[$(i)]"}
$function pandamium:impl/font/segment/count {ns:"pandamium:temp",path:"sign_messages[$(i)]"}
scoreboard players set <text_changed> variable 0
execute if score <segment.lines> variable < <segment.before> variable run scoreboard players set <text_changed> variable 1
execute if score <text_changed> variable matches 1 run scoreboard players add <lines_changed> variable 1
$function pandamium:impl/font/segment/normalize {ns:"pandamium:temp",path:"sign_messages[$(i)]"}