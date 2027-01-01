#ckr_utils:guis/track_edit/save_button/append_marker
# ckr_utils:guis/track_edit/save_button调用
# 执行者为赛道标记。每条有向连线各存一项，里程单位为格
# 端点坐标减去场地中心后保存，方便在其他场地加载同一条赛道

function ckr_utils:track_marker/_get
execute store result score vec_x int run data get storage vp_core:io field_center[0] -10000
execute store result score vec_y int run data get storage vp_core:io field_center[1] -10000
execute store result score vec_z int run data get storage vp_core:io field_center[2] -10000
function ckr_utils:track_marker/_shift_vec
function ckr_utils:track_marker/_model
data modify storage ckr_utils:io temp.marker_plates append from storage ckr_utils:io result
