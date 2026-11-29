#ckr_items:bolt/explode
# ckr_items:bolt/arrow_set异步调用

data modify entity 0-0-0-0-1 Thrower set from entity @s data.master_uuid
execute as 0-0-0-0-1 on origin run tag @s add tmp

# 至少有一束闪电
execute at @s run summon minecraft:lightning_bolt

# 对怪物造成伤害
execute store result score inp int run random value 16..35 ckr_mobs:damage_rand
data modify storage ckr_mobs:io input_uuid set from entity @e[tag=tmp,limit=1] UUID
execute at @s as @e[tag=ckr_mobs,distance=..4] run function ckr_mobs:generic/_damage_as
# 召唤闪电
execute at @s at @e[tag=ckr_mobs,distance=..4] run summon minecraft:lightning_bolt

# 对载具造成伤害
execute store result score inp int run random value 40..80 ckr_mobs:damage_rand
execute at @s as @e[type=minecraft:item_display,tag=ckr_vehicle,tag=!tmp,distance=..5.5] on passengers on passengers run function ckr_player:_cost_vehicle
# 召唤闪电
execute at @s at @e[type=minecraft:item_display,tag=ckr_vehicle,tag=!tmp,distance=..5.5] run summon minecraft:lightning_bolt

tag @e[tag=tmp] remove tmp