#ckr_utils:constructors/spawn_markers/_iter_all
# 在一次调用中加载 list_markers 里的所有剩余线段
# 遇到错误立即停止。vp_progress 为 100 时，列表为空才表示全部成功

function ckr_utils:constructors/spawn_markers/_iter
execute unless score vp_progress int matches 100.. run function ckr_utils:constructors/spawn_markers/_iter_all
