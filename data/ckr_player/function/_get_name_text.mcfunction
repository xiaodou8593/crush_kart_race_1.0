#ckr_player:_get_name_text
# 获取玩家名字
# 传入玩家为执行者

data modify storage ckr_player:io result set value {text:""}
item replace entity 0-0-0-0-2 container.0 with glass
item modify entity 0-0-0-0-2 container.0 ckr_player:get_name
data modify storage ckr_player:io result.text set from entity 0-0-0-0-2 item.components."minecraft:lore"[0].text