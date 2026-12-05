data modify storage cnk:temp wine_rack.items set from entity @s item.components."minecraft:bundle_contents"

# Update the custom model data of the wine_rack
data modify storage cnk:temp wine_rack.cmd set value {flags:[false,false,false,false],colors:[0,0,0,0]}
execute store success storage cnk:temp wine_rack.cmd.flags[0] byte 1 run data modify storage cnk:temp wine_rack.cmd.colors[0] set from storage cnk:temp wine_rack.items[{components:{"minecraft:custom_data":{"cnk":{"wine_rack":{"slot":0b}}}}}].components."minecraft:custom_data".cnk.wine.color
execute store success storage cnk:temp wine_rack.cmd.flags[1] byte 1 run data modify storage cnk:temp wine_rack.cmd.colors[1] set from storage cnk:temp wine_rack.items[{components:{"minecraft:custom_data":{"cnk":{"wine_rack":{"slot":1b}}}}}].components."minecraft:custom_data".cnk.wine.color
execute store success storage cnk:temp wine_rack.cmd.flags[2] byte 1 run data modify storage cnk:temp wine_rack.cmd.colors[2] set from storage cnk:temp wine_rack.items[{components:{"minecraft:custom_data":{"cnk":{"wine_rack":{"slot":2b}}}}}].components."minecraft:custom_data".cnk.wine.color
execute store success storage cnk:temp wine_rack.cmd.flags[3] byte 1 run data modify storage cnk:temp wine_rack.cmd.colors[3] set from storage cnk:temp wine_rack.items[{components:{"minecraft:custom_data":{"cnk":{"wine_rack":{"slot":3b}}}}}].components."minecraft:custom_data".cnk.wine.color
data modify entity @s item.components."minecraft:custom_model_data" set from storage cnk:temp wine_rack.cmd

# Observer support
execute rotated as @s run setblock ^ ^ ^-0.51 minecraft:crafter[orientation=down_north] replace
execute rotated as @s run setblock ^ ^ ^-0.51 minecraft:crafter[orientation=up_north] replace

# Comparator support
execute store result score $wine_count cnk.dummy run data get storage cnk:temp wine_rack.items
execute if score $wine_count cnk.dummy matches 0 rotated as @s run data remove block ^ ^ ^-0.51 disabled_slots
execute if score $wine_count cnk.dummy matches 1 rotated as @s run data modify block ^ ^ ^-0.51 disabled_slots set value [I; 0]
execute if score $wine_count cnk.dummy matches 2 rotated as @s run data modify block ^ ^ ^-0.51 disabled_slots set value [I; 0, 1]
execute if score $wine_count cnk.dummy matches 3 rotated as @s run data modify block ^ ^ ^-0.51 disabled_slots set value [I; 0, 1, 2]
execute if score $wine_count cnk.dummy matches 4 rotated as @s run data modify block ^ ^ ^-0.51 disabled_slots set value [I; 0, 1, 2, 3]