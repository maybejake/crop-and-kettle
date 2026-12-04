execute as @p[tag=cnk.interact_specialty_cake,distance=..20] run function cnk:specialty_cake/icing/base_layer/as_icer

data modify storage cnk:temp icing.colors set value []

# number of pixels
scoreboard players set $loops cnk.dummy 428

# extra for item base
scoreboard players add $loops cnk.dummy 1

function cnk:specialty_cake/icing/base_layer/loop

data modify entity @s item.components."minecraft:custom_model_data".flags[0] set value true
data modify entity @s item.components."minecraft:custom_model_data".colors set from storage cnk:temp icing.colors

playsound minecraft:block.honey_block.place block @a ~ ~ ~ 1 0.5

function cnk:specialty_cake/icing/base_layer/particle with storage cnk:temp icing

tag @s add cnk.specialty_cake.iced
