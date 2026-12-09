# @s is the player at @s!
# The menu entity no longer exists (a creative player hitting it destroys it, even if invulnerable)

# Its contents were dropped as items. They are already saved in the backpack, so remove them to avoid duplicating:
execute as @e[type=item,distance=..2.5] unless data entity @s Thrower run function backpacks:bp/control/menu_destroyed_item

# Interaction entity of the menu:
tag @s add backpacks.backpack_menu_this_player_interaction
execute as @e[tag=backpacks.interaction_ready] if score @s backpacks.id = @p[tag=backpacks.backpack_menu_this_player_interaction] backpacks.id run kill @s
tag @s remove backpacks.backpack_menu_this_player_interaction

# Allow the menu to be summoned again:
team leave @s
tag @s remove backpacks.backpack_menu_summoned
