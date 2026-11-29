advancement revoke @s only cnk:hit_specialty_cake

tag @s add cnk.hit_specialty_cake
execute as @n[type=minecraft:interaction,tag=cnk.specialty_cake_interaction,nbt={attack:{}},distance=..20] run function cnk:specialty_cake/hit/on_interaction
tag @s remove cnk.hit_specialty_cake
