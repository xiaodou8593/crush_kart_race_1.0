#ckr_utils:constructors/spawn_water/center_rec_stone
# ckr_utils:constructors/spawn_water/_iter调用

# 设置构造进度
scoreboard players set vp_progress int 15
# 下一刻跳转到dfs_1状态
data modify storage vp_core:io constructor_state set value "dfs_1"

data modify storage ckr_utils:io input set from storage ckr_utils:io water_area_plate
function ckr_utils:water_area/_proj

# 根据椭圆构造中心区域石头长方体