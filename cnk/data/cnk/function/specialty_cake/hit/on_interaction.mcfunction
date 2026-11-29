execute on target unless entity @s[tag=cnk.hit_specialty_cake] run return fail

data remove entity @s attack
execute on vehicle at @s run function cnk:specialty_cake/hit/on_display
