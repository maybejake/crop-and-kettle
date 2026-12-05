$data modify storage cnk:temp wine_rack.item set from entity @s item.components."minecraft:bundle_contents"[{components:{"minecraft:custom_data":{"cnk":{"wine_rack":{"slot":$(slot)b}}}}}]
data remove storage cnk:temp wine_rack.item.components."minecraft:custom_data".cnk.wine_rack

# NOTE: We're using prepend since it's not possible to set the first index in the container if the index doesn't exist (no items)
data modify block -30000000 37 1608 Items prepend from storage cnk:temp wine_rack.item

execute as @p[tag=cnk.interact_wine_rack,distance=..20] at @s run function cnk:wine_rack/interact/as_player/remove

$data remove entity @s item.components."minecraft:bundle_contents"[{components:{"minecraft:custom_data":{"cnk":{"wine_rack":{"slot":$(slot)b}}}}}]
$data modify entity @s item.components."minecraft:custom_model_data".flags[$(slot)] set value false

function cnk:wine_rack/update
