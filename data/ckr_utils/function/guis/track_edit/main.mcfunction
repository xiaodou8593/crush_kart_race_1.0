#ckr_utils:guis/track_edit/main
# iframe:using_gui 每刻调用，执行者为编辑玩家

execute store result score temp_cnt int if items entity @s hotbar.* *[minecraft:custom_data~{iframe_ui:1b}]
execute if score temp_cnt int matches 9 run return run tag @s add iframe_update
execute unless score temp_cnt int matches 8 run return run function ckr_utils:guis/track_edit/exit

# 返回主界面时先画一次白线，以后每 12 刻刷新
scoreboard players remove @s ckr_route_step 1
execute if score @s ckr_route_step matches ..0 run function ckr_utils:guis/marker_edit/_render_lines

data modify storage iframe:io sel set value {}
data modify storage iframe:io sel set from entity @s SelectedItem

# 检测满4个斜面点
execute store result score temp_cnt int if entity @e[tag=ckr_slope_point]
execute if score temp_cnt int matches 4.. run function ckr_utils:guis/track_edit/place_slope

# 检测满2个平面点
execute store result score temp_cnt int if entity @e[tag=ckr_plane_point]
execute if score temp_cnt int matches 2.. run function ckr_utils:guis/track_edit/place_plane

# 删除质点运动
execute as @e[tag=ckr_del_point] run function ckr_utils:guis/track_edit/del_point/main
execute as @e[tag=ckr_del_point] run function ckr_utils:guis/track_edit/del_point/main
execute as @e[tag=ckr_del_point] run function ckr_utils:guis/track_edit/del_point/main

# 发射删除质点按钮
execute if score @s iframe_crc_state matches 1 \
	if data storage iframe:io sel.components."minecraft:custom_data"{button:3b} \
	run function ckr_utils:guis/track_edit/del_point/shoot

# 存储按钮
execute if score @s iframe_crc_state matches 1 \
	if data storage iframe:io sel.components."minecraft:custom_data"{button:4b} \
	run return run function ckr_utils:_save_track

# 进入structure manager
execute if score @s iframe_crc_state matches 1 \
	if data storage iframe:io sel.components."minecraft:custom_data"{button:5b} \
	run function ckr_utils:guis/track_edit/structure_manager

# 进入路线编辑器
execute if score @s iframe_crc_state matches 1 \
	if data storage iframe:io sel.components."minecraft:custom_data"{button:6b} \
	run return run function ckr_utils:guis/track_edit/_enter_marker

# 只认新按下的右键，从路线界面返回时松开右键不会退出
execute if score @s iframe_crc_state matches 2 \
	if data storage iframe:io sel.components."minecraft:custom_data"{button:8b} \
	run return run function ckr_utils:guis/track_edit/exit
