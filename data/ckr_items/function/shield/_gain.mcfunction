#ckr_items:shield/_gain
# 获取物品数据模板

scoreboard players set price int 30
scoreboard players set unbuy int 1
data modify storage ckr_items:io main_func set value "ckr_items:shield/main"
data modify storage ckr_items:io buy_success_func set value "ckr_items:shield/_buy_success"

function ckr_items:shield/_model
data modify storage ckr_items:io result merge value {\
	id:"minecraft:light_blue_stained_glass_pane",\
	count:1,\
	components:{\
		"minecraft:custom_name":[{"text":"无敌护盾","color":"dark_aqua","bold":true},{"text":" - 30金币","color":"gold"}],\
		"minecraft:custom_model_data":{floats:[0.0f]},\
		"minecraft:custom_data":{},\
		"minecraft:consumable":{consume_seconds:1024.0f}\
	}\
}