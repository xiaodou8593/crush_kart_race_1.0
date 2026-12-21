#ckr_utils:custom_area/set_operation
# ckr_utils:custom_area/_new调用

#function ckr_utils:custom_area/_get
#function ckr_utils:custom_area/_update_display

scoreboard players operation @s module_id = #ckr_utils:custom_area/ module_id

execute store result score @s ckr_utils_custom_area_id run scoreboard players add #id ckr_utils_custom_area_id 1