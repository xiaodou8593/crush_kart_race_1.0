#ckr_utils:constructors/spawn_decos/set
# ckr_utils:constructors/spawn_decos/_new调用

execute store result score @s vp_progress run data get storage ckr_utils:io input.vp_progress
data modify entity @s data.list_decos set from storage ckr_utils:io input.list_decos
execute store result score @s decos_cnt run data get storage ckr_utils:io input.decos_cnt
data modify entity @s data.field_center set from storage ckr_utils:io input.field_center

# 获取模块编号
scoreboard players operation @s module_id = #ckr_utils:constructors/spawn_decos/ module_id