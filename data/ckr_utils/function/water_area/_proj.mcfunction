#ckr_utils:water_area/_proj
# 把数据模板投射到临时对象
# 输入数据模板storage ckr_utils:io input

execute store result score x int run data get storage ckr_utils:io input.center[0] 10000
execute store result score y int run data get storage ckr_utils:io input.center[1] 10000
execute store result score z int run data get storage ckr_utils:io input.center[2] 10000
execute store result score a_min int run data get storage ckr_utils:io input.inner_bound[0] 10000
execute store result score b_min int run data get storage ckr_utils:io input.inner_bound[1] 10000
execute store result score a_max int run data get storage ckr_utils:io input.outer_bound[0] 10000
execute store result score b_max int run data get storage ckr_utils:io input.outer_bound[1] 10000
execute store result score h int run data get storage ckr_utils:io input.h 10000