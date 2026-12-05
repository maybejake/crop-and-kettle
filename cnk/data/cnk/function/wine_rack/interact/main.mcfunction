advancement revoke @s only cnk:interact_wine_rack
stopsound @a[distance=..16] * block.chest.locked

# Store the player's item and get a code for the kind of item it was.
# If the code was 0, it means an invalid item was used on the wine rack - we can skip the rest of the function
execute store result score $used_item cnk.dummy run function cnk:wine_rack/interact/get_item
execute unless score $used_item cnk.dummy matches 1.. run return fail

# Start the Iris raycast. We're only searching for crafters, so no blacklist needed
data remove storage cnk.iris:settings Callback
data remove storage cnk.iris:settings Blacklist
data merge storage cnk.iris:settings {TargetEntities:false,MaxRecursionDepth:16,Whitelist:"minecraft:crafter"}
execute store result score $max_distance cnk.dummy run attribute @s minecraft:block_interaction_range get 1000000
execute at @s anchored eyes positioned ^ ^ ^ store result score $distance cnk.dummy run function cnk.iris:get_target

data remove storage cnk:temp wine_rack
# If the raycast succeeded, tag the player to be able to target them after switching executor
tag @s add cnk.interact_wine_rack
execute if score $distance cnk.dummy <= $max_distance cnk.dummy at @n[type=minecraft:marker, tag=cnk.iris.targeted_block] run function cnk:wine_rack/interact/find_wine_rack
tag @s remove cnk.interact_wine_rack
