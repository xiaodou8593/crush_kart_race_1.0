#ckr_utils:guis/marker_edit/render/draw
# ckr_utils:guis/marker_edit/render/line调用

execute if score temp_lines int matches 1 run scoreboard players set loop int 0
execute if score temp_lines int matches 1 run function ckr_utils:guis/marker_edit/render/step
execute if score temp_arrow int matches 0 run return 0

# 画箭头会移走 B 处的世界实体，所以先画 B 端。箭长 4 格，箭尖停在 B 前 0.4 格
execute positioned as @s if entity @a[tag=ckr_route_view,distance=..20,limit=1] positioned ^ ^ ^-4.4 run function ckr_utils:guis/marker_edit/render/arrow
execute if entity @a[tag=ckr_route_view,distance=..20,limit=1] positioned ^ ^ ^0.4 run function ckr_utils:guis/marker_edit/render/arrow
