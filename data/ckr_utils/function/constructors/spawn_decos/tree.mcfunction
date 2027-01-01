#ckr_utils:constructors/spawn_decos/tree
# ckr_utils:constructors/spawn_decos/iter/tree、ckr_utils:constructors/spawn_decos/main/forest调用

function ckr_decos:glow_tree/_proj
execute store result score vec_x int run data get storage vp_core:io field_center[0] 10000
execute store result score vec_y int run data get storage vp_core:io field_center[1] 10000
execute store result score vec_z int run data get storage vp_core:io field_center[2] 10000
function ckr_decos:glow_tree/_shift_vec
# 构造器位于原点，可直接用它放置模板，放完后由树模块送回原点
function ckr_decos:glow_tree/_update_display
