execute unless block ~ ~ ~ #cnk:air run return fail
execute unless block ~ ~1 ~ #cnk:air run return fail

setblock ~ ~ ~ minecraft:wheat[age=0] replace
playsound minecraft:item.crop.plant block @a ~ ~ ~ 1 1

# summon
execute align xyz run summon item_display ~0.5 ~ ~0.5 {item_display:"ground",Tags:["cnk.tomato_crop","cnk.crop","cnk.ticking_crop","cnk.base_wheat","smithed.block","smithed.entity","smithed.strict"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.01f,1.01f,1.01f]},item:{id:"minecraft:barrier",count:1,components:{"minecraft:item_name":{translate:"block.cnk.tomato_crops",fallback:"Tomato Crops"},"minecraft:custom_data":{"$jade:stack":{"id":"cnk:tomato_crops"}},"minecraft:item_model":"cnk:tomato_crop"}},Passengers: \
    [ \
        {id:"minecraft:interaction",Tags:["cnk.crop_interaction","smithed.block","smithed.entity","smithed.strict"],width:1.001} \
    ] \
}

# setup data
execute align xyz positioned ~0.5 ~ ~0.5 as @n[type=minecraft:item_display,tag=cnk.tomato_crop,distance=..0.1] run function cnk:seeds/tomato/setup

# success
return 1
