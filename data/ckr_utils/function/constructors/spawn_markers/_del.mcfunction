#ckr_utils:constructors/spawn_markers/_del
# 删除路线构造器，保留已生成的赛道标记
# 执行者为 spawn_markers 实例

execute if data entity @s data.batch run function ckr_utils:constructors/spawn_markers/del with entity @s data
kill @s
