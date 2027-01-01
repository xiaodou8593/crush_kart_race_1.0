#ckr_utils:track_marker/set
# ckr_utils:track_marker/_new调用
# 如果线段数据没有通过检查，删除 _new 刚生成的空标记

tag @s add result
tag @s add ckr_utils_track_marker

execute if function ckr_utils:track_marker/_store run return 1
kill @s
return fail
