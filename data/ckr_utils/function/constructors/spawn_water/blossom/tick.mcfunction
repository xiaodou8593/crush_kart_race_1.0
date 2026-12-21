#ckr_utils:constructors/spawn_water/blossom/tick
# ckr_utils:constructors/spawn_water/_iter调用

# 读取剩余岸线
execute store result score temp_left int run data get storage ckr_utils:io blossom_shore
execute unless score temp_left int matches 1.. run return run data modify storage vp_core:io constructor_state set value "over"

# 投射水域参数
data modify storage ckr_utils:io input set from storage ckr_utils:io water_area_plate
function ckr_utils:water_area/_proj
scoreboard players operation temp_depth int = h int
scoreboard players operation temp_depth int /= 10000 int
scoreboard players operation temp_bed int = y int
scoreboard players operation temp_bed int /= 10000 int
scoreboard players operation temp_top int = temp_bed int
scoreboard players operation temp_top int += temp_depth int
data modify storage ckr_utils:io bloom set value {}
data modify storage ckr_utils:io bloom.cx set from storage ckr_utils:io water_area_plate.center[0]
data modify storage ckr_utils:io bloom.cz set from storage ckr_utils:io water_area_plate.center[2]
execute store result storage ckr_utils:io bloom.y int 1 run scoreboard players get temp_top int
execute store result storage ckr_utils:io bloom.bed int 1 run scoreboard players get temp_bed int

# 初始化本刻迭代
scoreboard players set temp_trees int 1
scoreboard players set temp_batch int 3
scoreboard players set inp int 150
scoreboard players set line_dy int 0
function ckr_utils:constructors/spawn_water/blossom/next

# 150点时进度为70..99，最后一批完成才允许over回收构造器
scoreboard players operation temp_left int /= 5 int
scoreboard players set vp_progress int 99
scoreboard players operation vp_progress int -= temp_left int
execute unless data storage ckr_utils:io blossom_shore[-1] run data modify storage vp_core:io constructor_state set value "over"