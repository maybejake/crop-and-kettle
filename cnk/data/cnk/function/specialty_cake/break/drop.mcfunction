$loot spawn ~ ~0.3 ~ loot {\
  "pools": [\
    {\
      "rolls": 1, \
      "entries": [ \
        { \
          "type": "minecraft:item", \
          "name": "minecraft:player_head", \
          "modifier": [ \
            {"type": "minecraft:set_components", "components": $(components)}, \
            {"type": "minecraft:set_components", "components": {"minecraft:profile":{"texture":"cnk:block/transparent_head"},"!minecraft:equippable":{},"minecraft:max_stack_size":1}} \
          ] \
        } \
      ] \
    } \
  ] \
}
