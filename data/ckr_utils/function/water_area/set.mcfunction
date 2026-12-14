#ckr_utils:water_area/set
# ckr_utils:water_area/_new调用

execute store result score @s x run data get storage ckr_utils:io input.center[0] 10000
execute store result score @s y run data get storage ckr_utils:io input.center[1] 10000
execute store result score @s z run data get storage ckr_utils:io input.center[2] 10000
execute store result score @s a_min run data get storage ckr_utils:io input.inner_bound[0] 10000
execute store result score @s b_min run data get storage ckr_utils:io input.inner_bound[1] 10000
execute store result score @s a_max run data get storage ckr_utils:io input.outer_bound[0] 10000
execute store result score @s b_max run data get storage ckr_utils:io input.outer_bound[1] 10000
execute store result score @s h run data get storage ckr_utils:io input.h 10000