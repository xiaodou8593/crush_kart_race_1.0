#ckr_utils:constructors/spawn_decos/iter/instance
# ckr_utils:constructors/spawn_decos/_iter调用
# 更新模型时 result 可能改变，@s 始终指向刚创建的装饰实例

tag @s add vp_instance
function module_control:_call_method {path:"_get"}
execute store result score vec_x int run data get storage vp_core:io field_center[0] 10000
execute store result score vec_y int run data get storage vp_core:io field_center[1] 10000
execute store result score vec_z int run data get storage vp_core:io field_center[2] 10000
function module_control:_next_method {path:"_shift_vec"}
function module_control:_next_method {path:"_store"}
function module_control:_next_method {path:"_update_display_as"}

execute store result score vp_progress int run data get storage ckr_utils:io list_decos
scoreboard players operation vp_progress int -= decos_cnt int
scoreboard players operation vp_progress int *= -1 int
scoreboard players operation @s int = vp_progress int
