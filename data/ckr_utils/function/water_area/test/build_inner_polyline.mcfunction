#ckr_utils:water_area/test/build_inner_polyline
# 聊天栏执行

kill @e[type=minecraft:shulker,tag=]
execute positioned -63.5 5.0 152.0 run function ckr_utils:water_area/test/summon_shulkers
function ckr_utils:water_area/_shulker_to

# 构造内层椭圆
scoreboard players operation a int = a_min int
scoreboard players operation b int = b_min int

execute store result storage math:io xyz[1] double 0.0001 run scoreboard players get y int
data modify storage math:io points set value []
# 获取所有采样点
scoreboard players set inp int 360
scoreboard players set ssloop int 0
execute if score ssloop int < inp int run function ckr_utils:constructors/spawn_water/outer_sampling_ssloop
# 采样点首位相接
data modify storage math:io points append from storage math:io points[0]

data modify storage math:io render_command set value "setblock ~ ~ ~ stone"
execute as @e[tag=math_marker,limit=1] run function math:polyline/_render_by_block