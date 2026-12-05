# Store the player's item
item replace block -30000000 37 1608 container.0 from entity @s weapon.mainhand

# Return a different code for each valid item
execute unless items block -30000000 37 1608 container.0 * run return 1
execute if items block -30000000 37 1608 container.0 *[minecraft:custom_data~{cnk:{wine:{}}}] run return 2
execute if items block -30000000 37 1608 container.0 *[minecraft:custom_data~{cnk:{spirit_sprite:true}}] run return 3

return fail