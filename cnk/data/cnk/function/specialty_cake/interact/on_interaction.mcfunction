execute on target unless entity @s[tag=cnk.interact_specialty_cake] run return fail

data remove entity @s interaction

execute store result score $piping_bag cnk.dummy if items entity @p[tag=cnk.interact_specialty_cake,distance=..20] weapon.mainhand minecraft:leather_horse_armor[minecraft:custom_data~{cnk:{piping_bag:true}}]

execute if score $piping_bag cnk.dummy matches 1 on vehicle at @s[tag=!cnk.specialty_cake.iced] unless score @s cnk.bites matches 1.. run return run function cnk:specialty_cake/icing/base_layer/main
execute if score $piping_bag cnk.dummy matches 1 on vehicle at @s[tag=cnk.specialty_cake.iced] unless score @s cnk.bites matches 1.. run return run function cnk:specialty_cake/icing/single/main
execute if score $piping_bag cnk.dummy matches 0 on vehicle at @s run return run function cnk:specialty_cake/eat/main
