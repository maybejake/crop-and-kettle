execute if entity @s[tag=cnk.specialty_cake.waxed] run return fail

execute as @p[tag=cnk.interact_specialty_cake,distance=..20] unless function cnk:specialty_cake/eat/on_eater run return fail

execute if score @s cnk.bites matches 6.. run return run function cnk:specialty_cake/eat/all_gone

scoreboard players add @s cnk.bites 1
execute store result entity @s item.components."minecraft:custom_model_data".floats[0] int 1 run scoreboard players get @s cnk.bites
