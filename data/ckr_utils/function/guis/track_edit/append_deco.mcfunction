#ckr_utils:guis/track_edit/append_deco
# ckr_utils:guis/track_edit/save_button调用

scoreboard players set min int 2147483647
scoreboard players operation min int < @e[tag=ckr_deco,tag=!tmp] int
execute as @e[tag=ckr_deco,tag=!tmp] if score @s int = min int run tag @s add stmp
execute as @e[tag=stmp,limit=1] run function module_control:_call_method {path:"_get"}
# 应用场地偏移
execute store result score vec_x int run data get storage vp_core:io field_center[0] 10000
execute store result score vec_y int run data get storage vp_core:io field_center[1] 10000
execute store result score vec_z int run data get storage vp_core:io field_center[2] 10000
scoreboard players operation vec_x int *= -1 int
scoreboard players operation vec_y int *= -1 int
scoreboard players operation vec_z int *= -1 int
execute as @e[tag=stmp,limit=1] run function module_control:_next_method {path:"_shift_vec"}
execute as @e[tag=stmp,limit=1] run function module_control:_next_method {path:"_model"}
data modify storage ckr_decos:io result.module_prefix set from storage module_control:io result.prefix
data modify storage ckr_utils:io temp.deco_plates append from storage ckr_decos:io result
tag @e[tag=stmp,limit=1] add tmp
tag @e[tag=stmp] remove stmp

execute if entity @e[tag=ckr_deco,tag=!tmp,limit=1] run function ckr_utils:guis/track_edit/append_deco