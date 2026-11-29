#ckr_items:bolt/_gain
# 获取物品数据模板

scoreboard players set price int 120
scoreboard players set unbuy int 1
scoreboard players set use_cnt int 12
data modify storage ckr_items:io trigger_func set value "ckr_items:bolt/_trigger"
data modify storage ckr_items:io main_slow_func set value "ckr_items:bolt/main_slow"
data modify storage ckr_items:io main_func set value "ckr_items:bolt/main"
data modify storage ckr_items:io buy_success_func set value "ckr_items:bolt/_buy_success"

function ckr_items:bolt/_model
data modify storage ckr_items:io result merge value {\
	id:"minecraft:white_stained_glass_pane",\
	count:1,\
	components:{\
		"minecraft:custom_name":[{"text":"闪电弓","color":"white","bold":true},{"text":" - 120金币","color":"gold"}],\
		"minecraft:custom_model_data":{floats:[0.0f]},\
		"minecraft:custom_data":{},\
		"minecraft:consumable":{consume_seconds:1024.0f}\
	}\
}