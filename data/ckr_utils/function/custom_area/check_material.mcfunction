#ckr_utils:custom_area/check_material

execute store result score res int run compute default integer ckr_utils:strip_area/_max_dis
execute if score res int matches 1.. run return fail

scoreboard players operation tempid int = @s ckr_utils_custom_area_id
data modify storage ckr_utils:io run_func set from entity @s data.run_func
execute as @e[tag=tmp,limit=1] run function ckr_utils:custom_area/info with storage ckr_utils:io {}