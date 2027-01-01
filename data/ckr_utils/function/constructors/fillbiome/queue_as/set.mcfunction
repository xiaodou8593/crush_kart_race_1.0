#ckr_utils:constructors/fillbiome/queue_as/set
# ckr_utils:constructors/fillbiome/_queue_as调用
# area_clear 决定调度顺序，module_id 指向群系构造器

tag @s add vp_constructor
tag @s add area_clear
tag @s add fillbiome
scoreboard players operation @s module_id = #ckr_utils:constructors/fillbiome/ module_id
execute store result score @s vp_progress run data get storage ckr_utils:io fillbiome_input.vp_progress
data modify entity @s data set from storage ckr_utils:io fillbiome_input
data remove entity @s data.vp_progress
