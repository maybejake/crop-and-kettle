advancement revoke @s only cnk:interact_specialty_cake

tag @s add cnk.interact_specialty_cake
execute as @n[type=minecraft:interaction,tag=cnk.specialty_cake_interaction,nbt={interaction:{}},distance=..20] at @s run function cnk:specialty_cake/interact/on_interaction
tag @s remove cnk.interact_specialty_cake
