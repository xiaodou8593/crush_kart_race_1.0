# 从尾部取点，25 个连续点构成一段：樱林 → 野花 → 露沙 → 岩滩。
scoreboard players remove temp_left int 1
scoreboard players operation stemp_arc int = temp_left int
scoreboard players operation stemp_arc int %= 25 int
scoreboard players operation stemp_band int = temp_left int
scoreboard players operation stemp_band int /= 25 int
scoreboard players operation stemp_band int %= 2 int
data modify storage ckr_utils:io bloom.x set from storage ckr_utils:io blossom_shore[-1][0]
data modify storage ckr_utils:io bloom.z set from storage ckr_utils:io blossom_shore[-1][2]
data remove storage ckr_utils:io blossom_shore[-1]

# 沿采样时的同一射线求外缘，避免在外椭圆以外的沙地上试种。长度均为万倍定点。
scoreboard players operation ssloop int = temp_left int
scoreboard players operation a int = a_min int
scoreboard players operation b int = b_min int
function math:ellipse/_to_uvec
scoreboard players operation a int = a_max int
scoreboard players operation b int = b_max int
execute store result score stemp_width int run compute default float math:ellipse/_calc_dist_uvec
execute store result score line_dx int run data get storage ckr_utils:io bloom.x 10000
execute store result score line_dz int run data get storage ckr_utils:io bloom.z 10000
scoreboard players operation line_dx int -= x int
scoreboard players operation line_dz int -= z int
execute store result score stemp_radius int run compute default float math:line/_norm_len
scoreboard players operation stemp_width int -= stemp_radius int
function ckr_utils:constructors/spawn_water/blossom/anchor with storage ckr_utils:io bloom

scoreboard players remove temp_batch int 1
execute if score temp_batch int matches 1.. if data storage ckr_utils:io blossom_shore[-1] run function ckr_utils:constructors/spawn_water/blossom/next
