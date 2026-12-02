#ckr_utils:_clear_test_track
# 清空测试轨道内的方块

data modify storage vp_core:io field_center set value [-63.5d, -60.0d, 152.0d]
data modify storage vp_core:io field_size set value 9
data modify storage vp_core:io field_height set value 2

# 临时area_clear构造器
data modify storage vp_core:io input set from storage vp_core:class area_clear_plate
execute store result score temp_size int run data get storage vp_core:io field_size
execute store result score temp_height int run data get storage vp_core:io field_height
execute store result storage vp_core:io input.field_size int 1 run scoreboard players add temp_size int 1
execute store result storage vp_core:io input.field_height int 1 run scoreboard players add temp_height int 1
data modify storage vp_core:io input.field_center set from storage vp_core:io field_center
function vp_core:constructors/area_clear/_proj
function vp_core:constructors/area_clear/_start
execute as 0-0-0-0-0 run function vp_core:constructors/area_clear/_iter_all