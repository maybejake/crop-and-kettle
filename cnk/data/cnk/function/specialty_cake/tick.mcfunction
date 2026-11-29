execute unless block ~ ~ ~ minecraft:air run return run function cnk:specialty_cake/break/break
execute unless block ~ ~-1 ~ #minecraft:blocks_motion run return run function cnk:specialty_cake/break/break
execute if score @s cnk.hit_count matches 1.. run return run function cnk:specialty_cake/break/check
