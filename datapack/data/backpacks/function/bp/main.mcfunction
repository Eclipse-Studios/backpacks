# @s & @p[advancements={backpacks:holding_bp=true}] is the player at @s! | Its menu is @n[tag=backpacks.this_backpack_menu]!

# Get menu:
execute as @e[tag=backpacks.backpack_menu_ready] if score @s backpacks.id = @p[advancements={backpacks:holding_bp=true}] backpacks.id run tag @s add backpacks.this_backpack_menu

# If the menu was destroyed (creative players can break it by left clicking) clean up and let it be summoned again:
execute unless entity @n[tag=backpacks.this_backpack_menu] run function backpacks:bp/control/menu_destroyed
execute unless entity @n[tag=backpacks.this_backpack_menu] run return run advancement revoke @s only backpacks:holding_bp

# Save last slot which held the backpack for prevention:
execute if predicate backpacks:other/save_last run function backpacks:bp/control/save_last

# Control:
function backpacks:bp/check/offhand
function backpacks:bp/check/mainhand
execute if predicate backpacks:bp/only_one run function backpacks:bp/control/check_id
execute at @s run function backpacks:bp/control/tp
execute if predicate backpacks:interaction/holding_menu run function backpacks:bp/container/interaction/main
execute as @n[tag=backpacks.this_backpack_menu] run function backpacks:bp/container/interaction/locked_slots/main

# Reset advancement:
tag @n[tag=backpacks.this_backpack_menu] remove backpacks.this_backpack_menu
advancement revoke @s only backpacks:holding_bp
