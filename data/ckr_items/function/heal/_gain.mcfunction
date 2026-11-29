#ckr_items:heal/_gain
# 获取物品数据模板

scoreboard players set price int 50
scoreboard players set unbuy int 1
data modify storage ckr_items:io trigger_func set value "ckr_items:heal/_trigger"
data modify storage ckr_items:io main_slow_func set value "ckr_items:heal/main_slow"
data modify storage ckr_items:io buy_success_func set value "ckr_items:heal/_buy_success"

function ckr_items:heal/_model
data modify storage ckr_items:io result merge value {\
	id:"minecraft:magenta_stained_glass_pane",\
	count:1,\
	components:{\
		"minecraft:custom_name":[{"text":"瞬间治疗","color":"red","bold":true},{"text":" - 50金币","color":"gold"}],\
		"minecraft:custom_model_data":{floats:[0.0f]},\
		"minecraft:custom_data":{},\
		"minecraft:consumable":{consume_seconds:1024.0f}\
	}\
}