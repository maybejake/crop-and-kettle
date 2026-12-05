kill @s
execute as @e[type=minecraft:item,distance=..20] if items entity @s contents *[minecraft:custom_data~{cnk:{custom_entity_piece:true}}] run kill @s
