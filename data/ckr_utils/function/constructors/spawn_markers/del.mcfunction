#ckr_utils:constructors/spawn_markers/del
# ckr_utils:constructors/spawn_markers/_del调用
# $(batch) 是即将删除的构造器批次，只清理它自己的路线

$data remove storage ckr_utils:io marker_batches.b$(batch)
