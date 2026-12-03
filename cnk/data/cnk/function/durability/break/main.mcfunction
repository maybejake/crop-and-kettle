data modify storage cnk:temp durability.id set from storage cnk:temp durability.item.id
data modify storage cnk:temp durability.components set value {}
data modify storage cnk:temp durability.components set from storage cnk:temp durability.item.components
function cnk:durability/break/particle with storage cnk:temp durability
