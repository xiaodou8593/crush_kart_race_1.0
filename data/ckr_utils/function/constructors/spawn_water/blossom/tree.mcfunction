#ckr_utils:constructors/spawn_water/blossom/tree
# ckr_utils:constructors/spawn_water/blossom/meadow调用

scoreboard players remove temp_trees int 1
execute if block ~ ~ ~ minecraft:moss_block run setblock ~ ~ ~ minecraft:grass_block
place feature minecraft:cherry ~ ~1 ~
# 树下的暖色地灯与花簇，不放置额外实体
execute if block ~ ~1 ~ minecraft:cherry_log if block ~1 ~ ~1 minecraft:grass_block run setblock ~1 ~ ~1 minecraft:ochre_froglight
execute if block ~ ~1 ~ minecraft:cherry_log positioned ~ ~ ~2 run function ckr_utils:constructors/spawn_water/blossom/petals

# 检测vp_core构造中
execute if data storage vp_core:io {control_state:"waiting"} run return fail
# 生成自定义事件区域
function ckr_utils:water_area/_push
tp @s ~ ~1 ~
data modify storage math:io xyz set from entity @s Pos
execute store result score x int run data get storage math:io xyz[0] 10000
execute store result score y int run data get storage math:io xyz[1] 10000
execute store result score z int run data get storage math:io xyz[2] 10000
scoreboard players set d int 50000
scoreboard players set h int 90000
scoreboard players set l int 50000
function ckr_utils:custom_area/_calc_chunk_range
data modify storage ckr_utils:io run_func set value "ckr_vehicles:_cherry_health"
function ckr_utils:custom_area/_model
data modify storage ckr_utils:io input set from storage ckr_utils:io result
function ckr_utils:custom_area/_new
tag @e[tag=result,limit=1] add vp_instance
function ckr_utils:water_area/_pop

# 区块安全
tp @s 0 0 0
