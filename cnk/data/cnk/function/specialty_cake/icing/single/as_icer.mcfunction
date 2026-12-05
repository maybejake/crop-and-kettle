data remove storage cnk.iris:settings Callback
data merge storage cnk.iris:settings {TargetEntities:false,Whitelist:"minecraft:cake",MaxRecursionDepth:16,Blacklist:"#cnk.iris:shape_groups/air"}

execute store result score $max_distance cnk.dummy run attribute @s minecraft:block_interaction_range get 1000000

setblock ~ ~ ~ minecraft:cake replace
execute at @s anchored eyes positioned ^ ^ ^ store result score $distance cnk.dummy run function cnk.iris:get_target
setblock ~ ~ ~ minecraft:air replace

# if we found the cake, get piping bag colour
execute if score $distance cnk.dummy <= $max_distance cnk.dummy run function cnk:specialty_cake/icing/get_color

advancement grant @s only cnk:visible/piping_bag
