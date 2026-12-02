advancement revoke @s only cnk:interact_wine_rack
stopsound @a[distance=..16] * block.chest.locked

data remove storage cnk.iris:settings Callback
data merge storage cnk.iris:settings {TargetEntities:false,MaxRecursionDepth:16,Whitelist:"minecraft:crafter"}
execute store result score $max_distance cnk.dummy run attribute @s minecraft:block_interaction_range get 1000000
execute at @s anchored eyes positioned ^ ^ ^ store result score $distance cnk.dummy run function cnk.iris:get_target

tag @s add cnk.interact_wine_rack
execute if score $distance cnk.dummy <= $max_distance cnk.dummy at @n[type=minecraft:marker, tag=cnk.iris.targeted_block] run function cnk:wine_rack/interact/find_wine_rack
tag @s remove cnk.interact_wine_rack

# summon minecraft:item_display ~ ~ ~ {Tags:["cnk.wine_rack_temp"],UUID:[I;415298924,-1273737446,-2082624865,298260373],view_range:0}
# item replace entity 18c0f56c-b414-4f1a-83dd-aa9f11c71795 contents from entity @s weapon.mainhand
#
# kill 18c0f56c-b414-4f1a-83dd-aa9f11c71795

# Try items first, then do a raycast from their respective function
# execute if items entity @s weapon.mainhand *[minecraft:custom_data~{cnk:{spirit_sprite:true}}] run return run function cnk:wine_rack/interact/sprite/find_crafter
# execute if items entity @s weapon.mainhand *[minecraft:custom_data~{cnk:{wine:{}}}] run return run function cnk:wine_rack/interact/insert
# execute unless items entity @s[tag=cnk.interact_wine_rack,distance=..20] weapon.mainhand * run function cnk:wine_rack/interact/remove