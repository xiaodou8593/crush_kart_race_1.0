#ckr_utils:constructors/spawn_water/outer_sampling
# ckr_utils:constructors/spawn_water/_iter调用

# 设置构造进度
scoreboard players set vp_progress int 50
# 下一刻跳转到outer_polyline状态
data modify storage vp_core:io constructor_state set value "outer_polyline"

data modify storage ckr_utils:io input set from storage ckr_utils:io water_area_plate
function ckr_utils:water_area/_proj
# 构造外层椭圆
scoreboard players operation a int = a_max int
scoreboard players operation b int = b_max int

# 设置最上层高度
scoreboard players operation stemp_h int = h int
scoreboard players operation stemp_h int /= 10000 int
scoreboard players operation stemp_h int *= 10000 int
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players operation stemp_h int += y int

# 保存实际岸线，去除闭合折线重复的尾点。沙滩铺完后逆序消费，避免重算噪声。
data modify storage ckr_utils:io blossom_shore set from storage math:io points
data remove storage ckr_utils:io blossom_shore[-1]
data modify storage math:io points set value []
# 获取所有采样点
scoreboard players set inp int 360
scoreboard players set ssloop int 0
execute if score ssloop int < inp int run function ckr_utils:constructors/spawn_water/outer_sampling_ssloop

# 采样点首位相接
data modify storage math:io points append from storage math:io points[0]
