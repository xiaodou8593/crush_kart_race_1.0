#ckr_utils:constructors/spawn_markers/_store
# 把加载进度、总段数和场地中心存回构造器
# 执行者为 spawn_markers 实例

scoreboard players operation @s vp_progress = vp_progress int
scoreboard players operation @s markers_cnt = markers_cnt int
data modify entity @s data.field_center set from storage vp_core:io field_center
