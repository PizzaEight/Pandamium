# Clears text and shadow colours from the line (parent + per-character), keeping text, styles and font.
data remove storage pandamium:text result.color
data remove storage pandamium:text result.shadow_color
data remove storage pandamium:text result.extra[].color
data remove storage pandamium:text result.extra[].shadow_color
data remove storage pandamium:text result.extra[].extra[].color
data remove storage pandamium:text result.extra[].extra[].shadow_color
data remove storage pandamium:text result.extra[].extra[].extra[].color
data remove storage pandamium:text result.extra[].extra[].extra[].shadow_color
return 1
