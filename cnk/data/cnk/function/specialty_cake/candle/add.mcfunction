execute as @p[tag=cnk.interact_specialty_cake,distance=..20] run function cnk:specialty_cake/candle/as_candler
data modify entity @s data.cnk.specialty_cake.candle set from storage cnk:temp specialty_cake.candle
