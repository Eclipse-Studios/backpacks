# @s is a non-thrown item near the player whose menu was destroyed!

execute store result score $item_age backpacks.temp run data get entity @s Age
execute if score $item_age backpacks.temp matches ..2 run kill @s
