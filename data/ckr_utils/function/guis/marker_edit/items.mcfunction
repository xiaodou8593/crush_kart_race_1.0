#ckr_utils:guis/marker_edit/items
# ckr_utils:guis/marker_edit/enter调用

clear @s

item replace entity @s hotbar.0 with minecraft:shulker_spawn_egg[\
	minecraft:custom_name={text:"放置路线点",color:"aqua"},\
	minecraft:custom_data={iframe_ui:1b,button:0b},\
	minecraft:entity_data={id:"minecraft:shulker",NoAI:1b,Silent:1b,NoGravity:1b,PersistenceRequired:1b,Color:3b,Tags:["ckr_route_new"],DeathLootTable:"minecraft:empty"}\
]

item replace entity @s hotbar.1 with minecraft:compass[\
	minecraft:custom_name={text:"两点连线",color:"yellow"},\
	minecraft:lore=[{text:"依次右键起点和终点，按顺序添加一条箭头",color:"gray",italic:false},{text:"再点起点或换工具可取消",color:"gray",italic:false}],\
	minecraft:custom_data={iframe_ui:1b,button:1b},\
	minecraft:consumable={consume_seconds:1024.0f}\
]

item replace entity @s hotbar.2 with minecraft:iron_sword[\
	minecraft:custom_name={text:"删除路线点",color:"red"},\
	minecraft:custom_data={iframe_ui:1b,button:2b},\
	minecraft:enchantments={"minecraft:sharpness":255}\
]

item replace entity @s hotbar.3 with minecraft:flint[\
	minecraft:custom_name={text:"断开路线点",color:"red"},\
	minecraft:lore=[{text:"沿箭头依次右键起点和终点，只断开这一条线",color:"gray",italic:false},{text:"再点起点或换工具可取消",color:"gray",italic:false}],\
	minecraft:custom_data={iframe_ui:1b,button:3b},\
	minecraft:consumable={consume_seconds:1024.0f}\
]

item replace entity @s hotbar.4 with minecraft:gold_nugget[\
	minecraft:custom_name={text:"设为起点",color:"gold"},\
	minecraft:custom_data={iframe_ui:1b,button:4b},\
	minecraft:consumable={consume_seconds:1024.0f}\
]

item replace entity @s hotbar.5 with minecraft:emerald[\
	minecraft:custom_name={text:"构建路线",color:"green"},\
	minecraft:custom_data={iframe_ui:1b,button:5b},\
	minecraft:consumable={consume_seconds:1024.0f}\
]

item replace entity @s hotbar.6 with minecraft:amethyst_shard[\
	minecraft:custom_name={text:"解构路线",color:"light_purple"},\
	minecraft:custom_data={iframe_ui:1b,button:6b},\
	minecraft:consumable={consume_seconds:1024.0f}\
]

item replace entity @s hotbar.8 with minecraft:clay_ball[\
	minecraft:custom_name={text:"返回赛道编辑器",color:"gray"},\
	minecraft:lore=[{text:"返回前自动构建路线",color:"gray",italic:false}],\
	minecraft:custom_data={iframe_ui:1b,button:8b},\
	minecraft:consumable={consume_seconds:1024.0f}\
]
