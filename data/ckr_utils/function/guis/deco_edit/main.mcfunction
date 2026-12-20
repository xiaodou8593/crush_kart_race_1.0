#ckr_utils:guis/deco_edit/main

data modify storage iframe:io inv set from entity @s Inventory
data modify storage iframe:io sel set value {}
data modify storage iframe:io sel set from entity @s SelectedItem

# 检测GUI发生变动
scoreboard players set update_gui int 0
execute unless data storage iframe:io inv[{Slot:0b}].components."minecraft:custom_data"{button:0b} run scoreboard players set update_gui int 1
execute unless data storage iframe:io inv[{Slot:1b}].components."minecraft:custom_data"{button:1b} run scoreboard players set update_gui int 1
execute unless data storage iframe:io inv[{Slot:2b}].components."minecraft:custom_data"{button:2b} run scoreboard players set update_gui int 1
execute if score update_gui int matches 1 run function ckr_utils:guis/deco_edit/items

# 检测tree_1_point
execute if entity @e[tag=ckr_tree_1_point,limit=1] run function ckr_utils:guis/deco_edit/place_tree_1

# 检测tunnel_point
execute store result score temp_cnt int if entity @e[tag=ckr_tunnel_point]
execute if score temp_cnt int matches 2.. run function ckr_utils:guis/deco_edit/place_tunnel

# 检测放置火把
tag @s add tmp
execute if score @s ckr_place_torch matches 1.. at @s anchored eyes positioned ^ ^ ^ as 0-0-0-0-0 run function ckr_utils:guis/deco_edit/place_torch
tag @s remove tmp

# 检测拆除火把
execute as @e[tag=ckr_decos_torch,limit=3,sort=random] run function ckr_utils:guis/deco_edit/torch_keep

# 退出GUI
execute if score @s iframe_crc_state matches 1 \
	if data storage iframe:io sel.components."minecraft:custom_data"{button:8b} \
	run return run function ckr_utils:guis/deco_edit/exit
execute unless data storage iframe:io inv[{Slot:8b}].\
	components."minecraft:custom_data"{button:8b} \
	run return run function ckr_utils:guis/deco_edit/exit