#ckr_utils:track_marker/_check
# 检查线段的半径、长度和里程能否用于创建或更新标记
# 输入为两端坐标、有效半径 radius 和本段前后的最短路程 prefix_dist、suffix_dist
# 通过时返回 1，段长和全程留给 _store 使用。未通过时返回失败

execute unless score radius int matches 1.. run return fail
execute unless score prefix_dist int matches 0.. run return fail
execute unless score suffix_dist int matches 0.. run return fail

# 按三维直线距离计算段长。两端不能重合，段长最多 48 格
execute store result score ckr_utils_track_marker_seg int run compute default float ckr_utils:track_marker/_seg_len
execute unless score ckr_utils_track_marker_seg int matches 1..480000 run return fail

# 本段长度大于 0。如果加完本段和剩余路程后总数没有变大，说明里程已超出记分板范围
scoreboard players operation ckr_utils_track_marker_total int = prefix_dist int
scoreboard players operation ckr_utils_track_marker_total int += ckr_utils_track_marker_seg int
scoreboard players operation ckr_utils_track_marker_total int += suffix_dist int
execute if score ckr_utils_track_marker_total int <= prefix_dist int run return fail

return 1
