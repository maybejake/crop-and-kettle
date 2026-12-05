setblock ~ ~ ~ minecraft:air replace

tag @s add cnk.specialty_cake.update
schedule function cnk:specialty_cake/delayed_update/main 1t
