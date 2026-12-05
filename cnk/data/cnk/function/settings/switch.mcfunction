execute if score @s cnk.settings matches 2 run function cnk:settings/toast
execute if score @s cnk.settings matches 3 if data storage cnk:admin settings{enable_cookbook_unlock:false} run return run function cnk:settings/unlock_disabled
execute if score @s cnk.settings matches 3 run function cnk:cookbook/unlock
execute if score @s cnk.settings matches 4 run function cnk:cookbook/reset
execute if score @s cnk.settings matches 5 run return run function cnk:settings/admin_panel
execute if score @s cnk.settings matches 6 run return run function cnk:statistics/main

function cnk:settings/open

scoreboard players reset @s cnk.settings
scoreboard players enable @s cnk.settings
