#ckr_utils:constructors/spawn_markers/main/step
# ckr_utils:constructors/spawn_markers/main调用
# $(batch) 来自构造器的 data.batch。只读这一批的第一段，生成成功后才移除

$scoreboard players set #batch ckr_marker_batch $(batch)
$execute unless data storage ckr_utils:io marker_batches.b$(batch)[0] run return run function ckr_utils:constructors/spawn_markers/iter/abort
$data modify storage ckr_utils:io input set from storage ckr_utils:io marker_batches.b$(batch)[0]
execute unless function ckr_utils:constructors/spawn_markers/iter/place run return run function ckr_utils:constructors/spawn_markers/iter/abort
$data remove storage ckr_utils:io marker_batches.b$(batch)[0]
$execute store result score stemp_remaining int run data get storage ckr_utils:io marker_batches.b$(batch)
function ckr_utils:constructors/spawn_markers/advance
