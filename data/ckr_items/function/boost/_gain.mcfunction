#ckr_items:boost/_gain
# 获取物品数据模板

scoreboard players set price int 20
scoreboard players set unbuy int 1
data modify storage ckr_items:io trigger_func set value "ckr_items:boost/_trigger"
data modify storage ckr_items:io buy_success_func set value "ckr_items:boost/_buy_success"

function ckr_items:boost/_model
data modify storage ckr_items:io result merge value {\
	id:"minecraft:blue_stained_glass_pane",\
	count:1,\
	components:{\
		"minecraft:custom_name":[{"text":"氮气加速","color":"aqua","bold":true},{"text":" - 20金币","color":"gold"}],\
		"minecraft:custom_model_data":{floats:[0.0f]},\
		"minecraft:custom_data":{},\
		"minecraft:consumable":{consume_seconds:1024.0f}\
	}\
}