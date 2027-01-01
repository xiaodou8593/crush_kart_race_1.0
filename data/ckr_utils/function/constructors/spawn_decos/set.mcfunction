#ckr_utils:constructors/spawn_decos/set
# ckr_utils:constructors/spawn_decos/_new调用

execute store result score @s vp_progress run data get storage ckr_utils:io input.vp_progress
execute store result score @s decos_cnt run data get storage ckr_utils:io input.decos_cnt
data modify entity @s data.field_center set from storage ckr_utils:io input.field_center
scoreboard players operation @s module_id = #ckr_utils:constructors/spawn_decos/ module_id

function ckr_decos:track_1/_select
execute if entity @s[tag=ckr_forest_decos] run function ckr_utils:constructors/spawn_decos/set/forest
execute unless entity @s[tag=ckr_forest_batch] run data modify entity @s data.list_decos set from storage ckr_utils:io input.list_decos

# 开局时已经选定本局的装饰版本。编辑器没有清场任务，跳过群系和时间设置
execute if entity @e[tag=vp_constructor,tag=area_clear,tag=!fillbiome,limit=1] run function ckr_utils:constructors/spawn_decos/set/biome
