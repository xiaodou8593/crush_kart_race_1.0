#ckr_utils:constructors/spawn_markers/init
# ckr_utils:_init调用

scoreboard objectives add int dummy
execute unless score module_control_inited int matches 1 run function module_control:_init

data modify storage module_control:io input set value {prefix:"ckr_utils:constructors/spawn_markers/",namespace:"ckr_utils"}
function module_control:data/_reg
scoreboard players operation #ckr_utils:constructors/spawn_markers/ module_id = res int

scoreboard objectives add vp_progress dummy
scoreboard objectives add markers_cnt dummy
# 加载失败时按批次编号找到要删除的标记
scoreboard objectives add ckr_marker_batch dummy

function ckr_utils:constructors/spawn_markers/_class
