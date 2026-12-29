#> Cycles every online player's tpa & mail trigger objectives so all clients refresh their
#> /trigger suggestion lists (e.g. after any player joins or leaves).
#> Arguments: none
data modify storage pandamium:temp tpa_mail_refresh set value {index:0}
function pandamium:impl/database/cache/refresh_all_tpa_mail/loop with storage pandamium:temp tpa_mail_refresh