# do raycast as icer
execute as @p[tag=cnk.interact_specialty_cake,distance=..20] run function cnk:specialty_cake/icing/single/as_icer

execute if score $distance cnk.dummy <= $max_distance cnk.dummy at @n[type=minecraft:marker,tag=cnk.iris.targeted_block] run function cnk:specialty_cake/icing/single/at_cake
