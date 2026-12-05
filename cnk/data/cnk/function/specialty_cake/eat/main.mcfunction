execute if entity @s[tag=cnk.specialty_cake.waxed] run return fail

execute as @p[tag=cnk.interact_specialty_cake,distance=..20] unless function cnk:specialty_cake/eat/on_eater run return fail

scoreboard players add @s cnk.bites 1

# update block state
execute if score @s cnk.bites matches 1 run setblock ~ ~ ~ minecraft:cake[bites=1] replace
execute if score @s cnk.bites matches 2 run setblock ~ ~ ~ minecraft:cake[bites=2] replace
execute if score @s cnk.bites matches 3 run setblock ~ ~ ~ minecraft:cake[bites=3] replace
execute if score @s cnk.bites matches 4 run setblock ~ ~ ~ minecraft:cake[bites=4] replace
execute if score @s cnk.bites matches 5 run setblock ~ ~ ~ minecraft:cake[bites=5] replace
execute if score @s cnk.bites matches 6 run setblock ~ ~ ~ minecraft:cake[bites=6] replace
execute if score @s cnk.bites matches 7.. run setblock ~ ~ ~ minecraft:air replace

# schedule model update
tag @s add cnk.specialty_cake.update
schedule function cnk:specialty_cake/delayed_update/main 2t
