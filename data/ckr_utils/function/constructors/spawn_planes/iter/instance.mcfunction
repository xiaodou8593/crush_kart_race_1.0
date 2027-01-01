#ckr_utils:constructors/spawn_planes/iter/instance
# ckr_utils:constructors/spawn_planes/_iter调用
# _update_display 会把 result 交给展示实体，@s 仍是平路实例

scoreboard players operation @s int = vp_progress int
tag @s add vp_instance
function vve:plane/_get
execute store result score vec_x int run data get storage vp_core:io field_center[0] 10000
execute store result score vec_y int run data get storage vp_core:io field_center[1] 10000
execute store result score vec_z int run data get storage vp_core:io field_center[2] 10000
function vve:plane/_shift_vec
function vve:plane/_store
function vve:plane/_update_display
data modify entity @s data.display_uuid set from entity @e[tag=result,limit=1] UUID
