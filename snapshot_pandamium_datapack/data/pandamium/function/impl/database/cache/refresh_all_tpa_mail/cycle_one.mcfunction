#> Cycles one online player's personal trigger objectives (tpa, mail, and the staff
#> commands kick/ban/jail/unjail/tp/player_info) so every client refreshes its /trigger
#> suggestions. Staff aliases are only actually enabled by the post line for staff players.
#> Arguments: username (from the online_players cache entry)
$function pandamium:impl/dynamic_triggers/cycle_objective/main {alias:"tpa.$(username)",trigger_name:"tpa"}
$function pandamium:impl/dynamic_triggers/cycle_objective/main {alias:"mail.$(username)",trigger_name:"mail"}
$function pandamium:impl/dynamic_triggers/cycle_objective/main {alias:"kick.$(username)",trigger_name:"kick"}
$function pandamium:impl/dynamic_triggers/cycle_objective/main {alias:"ban.$(username)",trigger_name:"ban"}
$function pandamium:impl/dynamic_triggers/cycle_objective/main {alias:"jail.$(username)",trigger_name:"jail"}
$function pandamium:impl/dynamic_triggers/cycle_objective/main {alias:"unjail.$(username)",trigger_name:"unjail"}
$function pandamium:impl/dynamic_triggers/cycle_objective/main {alias:"tp.$(username)",trigger_name:"tp"}
$function pandamium:impl/dynamic_triggers/cycle_objective/main {alias:"player_info.$(username)",trigger_name:"player_info"}