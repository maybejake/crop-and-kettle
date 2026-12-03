$execute rotated $(rotation) 0.0 positioned ~ ~0.25 ~ run summon item_display ^ ^ ^-0.15 {item_display:"ground",Tags:["cnk.faucet_closed","cnk.block","cnk.ticking.always","cnk.faucet","smithed.block","smithed.entity","smithed.strict"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.01f,1.01f,1.01f],translation:[0.0f,0.25f,0.15f]},item:{id:"minecraft:barrier",count:1,components:{"minecraft:item_name":$(item_name),"minecraft:item_model":"cnk:faucet_closed","minecraft:custom_data":{"$jade:stack":{"id":"cnk:faucet"}}}},Rotation:[$(rotation),0.0],Passengers:\
    [\
        {id:"minecraft:interaction",Tags:["cnk.faucet_interaction","smithed.block","smithed.entity","smithed.strict"],height:0.65,width:0.7},\
    ]}
