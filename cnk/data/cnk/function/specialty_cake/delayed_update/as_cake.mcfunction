execute if score @s cnk.bites matches 7.. run return run function cnk:specialty_cake/delayed_update/kill

execute unless block ~ ~ ~ minecraft:cake run return run function cnk:specialty_cake/break/break

# update model
tag @s remove cnk.specialty_cake.update
execute store result entity @s item.components."minecraft:custom_model_data".floats[0] int 1 run scoreboard players get @s cnk.bites
execute if score @s cnk.bites matches 4.. run data modify entity @s transformation merge value {translation:[0.002f,0.502f,0.0f],scale:[1.006f,1.002f,1.002f]}

