execute on target unless entity @s[tag=cnk.interact_specialty_cake] run return fail

data remove entity @s interaction

execute if score $candle cnk.dummy matches 1.. on vehicle unless score @s cnk.bites matches 1.. unless block ~ ~ ~ #minecraft:candle_cakes run return run function cnk:specialty_cake/candle/add
execute if score $axe cnk.dummy matches 1.. on vehicle at @s[tag=cnk.specialty_cake.waxed] run return run function cnk:specialty_cake/wax/remove
execute if score $honeycomb cnk.dummy matches 1.. on vehicle at @s[tag=!cnk.specialty_cake.waxed] run return run function cnk:specialty_cake/wax/add
execute if score $piping_bag cnk.dummy matches 1.. on vehicle at @s[tag=!cnk.specialty_cake.iced] unless score @s cnk.bites matches 1.. run return run function cnk:specialty_cake/icing/base_layer/main
execute if score $piping_bag cnk.dummy matches 1.. on vehicle at @s[tag=cnk.specialty_cake.iced] unless score @s cnk.bites matches 1.. run return run function cnk:specialty_cake/icing/single/main
execute if score $piping_bag cnk.dummy matches 0 on vehicle at @s run return run function cnk:specialty_cake/eat/main
