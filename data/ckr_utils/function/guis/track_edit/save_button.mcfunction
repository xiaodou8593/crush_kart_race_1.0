#ckr_utils:guis/track_edit/save_button
# ckr_utils:_save_track调用
# 保存的坐标以场地中心为原点。没有路线的赛道也能保存

function iframe:player_space/_get
data modify storage ckr_utils:io temp set value {slope_plates:[],plane_plates:[],strip_plates:[],wall_plates:[],pool_plates:[],deco_plates:[]}
execute if data storage iframe:io player.track_config run data modify storage ckr_utils:io temp merge from storage iframe:io player.track_config

# 旧版编辑器可能只给展示实体编号，补齐缺失分数以便按序保存
scoreboard players add @e[tag=ckr_plane] int 0
scoreboard players add @e[tag=ckr_slope] int 0
scoreboard players add @e[tag=ckr_deco] int 0

execute if entity @e[tag=ckr_slope,tag=!tmp,limit=1] run function ckr_utils:guis/track_edit/append_slope
execute if entity @e[tag=ckr_plane,tag=!tmp,limit=1] run function ckr_utils:guis/track_edit/append_plane
execute if entity @e[tag=ckr_utils_strip_area,tag=!tmp,limit=1] run function ckr_utils:guis/track_edit/append_strip
execute if entity @e[tag=ckr_utils_wall_area,tag=!tmp,limit=1] run function ckr_utils:guis/track_edit/append_wall
execute if entity @e[tag=ckr_utils_pool_area,tag=!tmp,limit=1] run function ckr_utils:guis/track_edit/append_pool
execute if entity @e[tag=ckr_deco,tag=!tmp,limit=1] run function ckr_utils:guis/track_edit/append_deco

# 用场上的标记重建列表，避免把上次加载的路线再写一遍
data modify storage ckr_utils:io temp.marker_plates set value []
execute as @e[tag=ckr_utils_track_marker,tag=!vp_instance] run function ckr_utils:guis/track_edit/save_button/append_marker
tag @e[tag=tmp] remove tmp

execute store success score temp_empty int if data storage ckr_utils:io temp{slope_plates:[],plane_plates:[],wall_plates:[],pool_plates:[],deco_plates:[]} \
	unless data storage ckr_utils:io temp.strip_plates[0] \
	unless data storage ckr_utils:io temp.marker_plates[0]
execute if score temp_empty int matches 1 run tellraw @s "赛道还是空的，请先添加路面、装饰或路线"
execute if score temp_empty int matches 1 run return fail

# 只有 keep 成功放下新箱子，才往第一格玻璃里写数据
execute at @s store success score temp_saved int run setblock ~ ~ ~ chest{Items:[{id:"minecraft:glass",count:1,Slot:0b}]} keep
execute unless score temp_saved int matches 1 run tellraw @s "脚下放不了箱子，请换一处空地"
execute unless score temp_saved int matches 1 run return fail

execute at @s store success score temp_saved int run data modify block ~ ~ ~ Items[0].components."minecraft:custom_data".track_data set from storage ckr_utils:io temp
execute unless score temp_saved int matches 1 run tellraw @s "赛道数据写入失败，请保留当前场地，暂时不要退出编辑器"
execute unless score temp_saved int matches 1 run return fail
tellraw @s "赛道已保存到脚下的箱子"
return 1
