#ckr_utils:load_track/check_markers
# ckr_utils:load_track/check_parts调用
# 按构造器的规则检查每一段，发现坏段就停止

data modify storage ckr_utils:io input set from storage ckr_utils:io temp_preview[-1]
execute unless function ckr_utils:track_marker/_proj run return fail
execute unless function ckr_utils:track_marker/_check run return fail

data remove storage ckr_utils:io temp_preview[-1]
execute if data storage ckr_utils:io temp_preview[0] run return run function ckr_utils:load_track/check_markers
return 1
