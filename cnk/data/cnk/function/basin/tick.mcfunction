
execute unless block ~ ~ ~ minecraft:barrier run return run function cnk:basin/break/break
execute if block ~ ~-1 ~ #cnk:banned_barrier_base run return run function cnk:basin/break/break
execute if score @s cnk.hit_count matches 1.. run return run function cnk:basin/break/check
