#ckr_utils:track_marker/_calc_info_as
# 找出本段上离车最近的点，计算车沿路线开到这里的里程
# 输入 coord{<x,int,1w>,<y,int,1w>,<z,int,1w>} 为车的位置。执行者为本段标记，执行位置在车上
# 输出<res,int> 车到这段线的距离小于 radius 时为 1，否则为 0
# 输出<cur_dist,int,1w> 最近点离段中点多远，前半段为负，后半段为正
# 输出<pre_dist,int,1w> 从赛道起点开到本段中点的最短路程
# 输出<total_dist,int,1w> 经过这段线跑完一圈的最短路程
# 输出vec{<vec_x,int,1w>,<vec_y,int,1w>,<vec_z,int,1w>} 本段上离车最近的点
# 输出fvec{<fvec_x,int,1w>,<fvec_y,int,1w>,<fvec_z,int,1w>} 沿本段前进的单位向量
# 查询不会改写 x、y、z 和调用方的 stemp_*，可以用同一组车坐标连续查询多段

# 先从本段起点 A 算距离。投影落在线段外时，取较近的端点
execute store result score cur_dist int run compute default float ckr_utils:track_marker/_along
execute store result score vec_x int run compute default integer ckr_utils:track_marker/_vec_x
execute store result score vec_y int run compute default integer ckr_utils:track_marker/_vec_y
execute store result score vec_z int run compute default integer ckr_utils:track_marker/_vec_z
execute store result score ckr_utils_track_marker_dist int run compute default float ckr_utils:track_marker/_distance
execute store success score res int if score ckr_utils_track_marker_dist int < @s radius

# cur_dist 以中点为零。一段长 10 格，从 A 开了 3 格时，cur_dist 就是 -2 格
# 载具用 pre_dist + cur_dist 得到从赛道起点算起的里程
scoreboard players operation cur_dist int -= @s half_len
scoreboard players operation pre_dist int = @s pre_dist
scoreboard players operation total_dist int = @s total_dist
scoreboard players operation fvec_x int = @s fvec_x
scoreboard players operation fvec_y int = @s fvec_y
scoreboard players operation fvec_z int = @s fvec_z
