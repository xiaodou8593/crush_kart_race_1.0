#ckr_utils:guis/marker_edit/render/line
# ckr_utils:guis/marker_edit/render/segment调用
# 执行位置留在起点 A，世界实体移到终点 B，白线和两支箭头都沿 A 到 B 的方向画

data modify entity 0-0-0-0-0 Pos set from entity @s data.end
execute as 0-0-0-0-0 facing entity @s feet run function ckr_utils:guis/marker_edit/render/draw
