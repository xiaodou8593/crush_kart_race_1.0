#ckr_utils:custom_area/info
# ckr_utils:custom_area/check_material调用

execute unless score @s ckr_utils_custom_area_id = tempid int run tag @s remove ckr_utils_custom_area_info
execute if entity @s[tag=ckr_utils_custom_area_info] run return fail
tag @s add ckr_utils_custom_area_info
$function $(run_func)
scoreboard players set @s ckr_utils_custom_area_info 15
scoreboard players operation @s ckr_utils_custom_area_id = tempid int
schedule function ckr_utils:custom_area/info_timer 1t replace