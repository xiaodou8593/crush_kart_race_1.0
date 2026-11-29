#ckr_items:bolt/arrow/main
# 闪电箭主程序

execute if data entity @s {inGround:1b} run return run kill @s

# 检测非master载具
execute on passengers run data modify entity 0-0-0-0-1 Thrower set from entity @s data.master_uuid
execute as 0-0-0-0-1 on origin run tag @s add tmp
execute at @s if entity @e[type=minecraft:item_display,tag=ckr_vehicle,tag=!tmp,distance=..5.0] run kill @s
tag @e[tag=tmp] remove tmp