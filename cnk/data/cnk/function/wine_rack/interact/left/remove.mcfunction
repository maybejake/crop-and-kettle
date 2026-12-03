data modify block -30000000 37 1608 Items[0] set from entity @s item.components."minecraft:bundle_contents"[{components:{"minecraft:custom_data":{"cnk":{"wine_rack":{"slot":2b}}}}}]
data remove block -30000000 37 1608 Items[0].components."minecraft:custom_data".cnk.wine_rack

execute as @p[tag=cnk.interact_wine_rack,distance=..20] at @s run function cnk:wine_rack/interact/as_player/remove

data remove entity @s item.components."minecraft:bundle_contents"[{components:{"minecraft:custom_data":{"cnk":{"wine_rack":{"slot":2b}}}}}]
data modify entity @s item.components."minecraft:custom_model_data".flags[2] set value false

function cnk:wine_rack/update
