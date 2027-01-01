#ckr_utils:track_marker/set_operation
# ckr_utils:track_marker/_store调用
# 按两个端点算出中点和前进方向，把 _check 算好的段长和全程存到标记上

function ckr_utils:track_marker/_set_segment
scoreboard players operation @s seg_len = ckr_utils_track_marker_seg int
execute store result score @s fvec_x run compute default float ckr_utils:track_marker/_fvec_x 10000
execute store result score @s fvec_y run compute default float ckr_utils:track_marker/_fvec_y 10000
execute store result score @s fvec_z run compute default float ckr_utils:track_marker/_fvec_z 10000

# cur_dist 从段中点算起，所以 pre_dist 也要算到中点，两者相加才是车的里程
scoreboard players operation @s half_len = ckr_utils_track_marker_seg int
scoreboard players operation @s half_len /= 2 int
scoreboard players operation @s pre_dist = prefix_dist int
scoreboard players operation @s pre_dist += @s half_len
scoreboard players operation @s total_dist = ckr_utils_track_marker_total int
scoreboard players operation @s module_id = #ckr_utils:track_marker/ module_id
