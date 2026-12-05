scoreboard players add @s cnk.confetti_cannon_timer 1

execute store result storage cnk:temp confetti.angle int 1 run random value 1..5
execute rotated ~ ~ run function cnk:confetti_cannon/particles/particle with storage cnk:temp confetti
execute rotated ~5 ~ run function cnk:confetti_cannon/particles/particle with storage cnk:temp confetti
execute rotated ~-5 ~ run function cnk:confetti_cannon/particles/particle with storage cnk:temp confetti
execute rotated ~ ~5 run function cnk:confetti_cannon/particles/particle with storage cnk:temp confetti
execute rotated ~ ~-5 run function cnk:confetti_cannon/particles/particle with storage cnk:temp confetti
execute rotated ~5 ~5 run function cnk:confetti_cannon/particles/particle with storage cnk:temp confetti
execute rotated ~-5 ~5 run function cnk:confetti_cannon/particles/particle with storage cnk:temp confetti
execute rotated ~5 ~-5 run function cnk:confetti_cannon/particles/particle with storage cnk:temp confetti
execute rotated ~-5 ~-5 run function cnk:confetti_cannon/particles/particle with storage cnk:temp confetti

execute if score @s cnk.confetti_cannon_timer matches 5.. positioned ^ ^-0.1 ^ run function cnk:confetti_cannon/particles/poof
execute if score @s cnk.confetti_cannon_timer matches 5.. run return run tag @s remove cnk.confetti_cannoneer
schedule function cnk:confetti_cannon/particles/loop 1t replace
