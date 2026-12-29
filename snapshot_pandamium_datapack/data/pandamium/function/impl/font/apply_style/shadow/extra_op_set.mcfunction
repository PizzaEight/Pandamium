# Sets the shadow colour alpha of pandamium:temp shadow_entry to <shadow.new_alpha>, keeping its colour.
function pandamium:impl/font/apply_style/shadow/get {ns:"pandamium:temp",path:"shadow_entry.shadow_color"}
scoreboard players operation <shadow.alpha> variable = <shadow.new_alpha> variable
function pandamium:impl/font/apply_style/shadow/set {ns:"pandamium:temp",path:"shadow_entry.shadow_color"}