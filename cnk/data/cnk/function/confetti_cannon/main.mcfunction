advancement revoke @s only cnk:use_confetti_cannon

playsound minecraft:entity.firework_rocket.blast player @a ~ ~ ~ 1 2
playsound minecraft:entity.firework_rocket.launch player @a ~ ~ ~ 1 2

tag @s add cnk.confetti_cannoneer
scoreboard players set @s cnk.confetti_cannon_timer 0
execute anchored eyes rotated as @s positioned ^ ^-0.4 ^0.4 run function cnk:confetti_cannon/particles/on_player
