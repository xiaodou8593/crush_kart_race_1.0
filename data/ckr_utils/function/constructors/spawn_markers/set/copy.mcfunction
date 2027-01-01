#ckr_utils:constructors/spawn_markers/set/copy
# ckr_utils:constructors/spawn_markers/set调用
# $(batch) 是构造器的批次编号。只在创建时复制一次路线，切换赛道不会影响已开始的批次

$return run data modify storage ckr_utils:io marker_batches.b$(batch) set from storage ckr_game:io list_tracks[0].marker_plates
