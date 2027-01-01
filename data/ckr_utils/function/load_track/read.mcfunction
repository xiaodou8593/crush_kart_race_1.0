#ckr_utils:load_track/read
# ckr_utils:_load_track调用
# 执行位置在箱子内。旧箱子里没有保存的列表按空列表处理

data modify storage ckr_utils:io temp_incoming set value {plane_plates:[],slope_plates:[],wall_plates:[],pool_plates:[],strip_plates:[],deco_plates:[],marker_plates:[]}
data modify storage ckr_utils:io temp_incoming merge from block ~ ~ ~ Items[{Slot:0b,id:"minecraft:glass"}].components."minecraft:custom_data".track_data
execute if data storage ckr_utils:io temp_incoming{plane_plates:[],slope_plates:[],wall_plates:[],pool_plates:[],strip_plates:[],deco_plates:[],marker_plates:[]} run data remove storage ckr_utils:io temp_incoming
execute unless data storage ckr_utils:io temp_incoming run tellraw @s "箱子里没有赛道，请检查第一格的玻璃"
execute unless data storage ckr_utils:io temp_incoming run return fail

# _spawn_track 一开始就会清场，所有检查都要在它之前完成
execute store success score temp_valid int run function ckr_utils:load_track/check_parts
data remove storage ckr_utils:io temp_preview
execute unless score temp_valid int matches 1 run data remove storage ckr_utils:io temp_incoming
execute unless score temp_valid int matches 1 run tellraw @s "赛道数据有误，请检查各类模板、路线端点和 48 格长度限制"
execute unless score temp_valid int matches 1 run return fail

data modify storage ckr_utils:io input set from storage ckr_utils:io temp_incoming
data remove storage ckr_utils:io temp_incoming
execute at @s run function ckr_utils:guis/track_edit/_spawn_track
execute if score #expected ckr_route_id matches 1.. if data storage ckr_utils:io list_markers[0] run return fail
scoreboard players set @s ckr_route_step 0
tellraw @s "已从箱子加载赛道"
return 1
