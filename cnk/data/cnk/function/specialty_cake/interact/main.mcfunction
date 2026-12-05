advancement revoke @s only cnk:interact_specialty_cake

execute store result score $piping_bag cnk.dummy if items entity @s weapon.mainhand minecraft:leather_horse_armor[minecraft:custom_data~{cnk:{piping_bag:true}}]
execute store result score $honeycomb cnk.dummy if items entity @s weapon.mainhand minecraft:honeycomb
execute store result score $axe cnk.dummy if items entity @s weapon.mainhand #minecraft:axes
execute store result score $candle cnk.dummy if items entity @s weapon.mainhand #minecraft:candles

tag @s add cnk.interact_specialty_cake
execute as @n[type=minecraft:interaction,tag=cnk.specialty_cake_interaction,nbt={interaction:{}},distance=..20] at @s run function cnk:specialty_cake/interact/on_interaction
tag @s remove cnk.interact_specialty_cake
