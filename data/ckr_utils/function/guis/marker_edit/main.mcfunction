#ckr_utils:guis/marker_edit/main
# iframe:using_gui 每刻调用，执行者为玩家

# 在编辑器里执行 /reload 后，首次使用时补建记分板
execute unless data storage ckr_utils:io marker_edit_init run function ckr_utils:guis/marker_edit/init

# 先处理本刻新放的点，避免退出时漏掉最后一个点
execute if entity @e[type=shulker,tag=ckr_route_new,limit=1] run scoreboard players set @s ckr_route_step 0
execute as @e[type=shulker,tag=ckr_route_new] at @s run function ckr_utils:guis/marker_edit/place
execute at @s run function ckr_utils:guis/marker_edit/main/recover

execute store result score temp_cnt int if items entity @s hotbar.* *[minecraft:custom_data~{iframe_ui:1b}]
execute if score temp_cnt int matches 9 run return run tag @s add iframe_update
execute unless score temp_cnt int matches 8 run return run function ckr_utils:guis/marker_edit/main/exit

data modify storage iframe:io sel set value {}
data modify storage iframe:io sel set from entity @s SelectedItem

# 发光的是准星当前指向的点，绿色的是第一次选中的点
function ckr_utils:guis/marker_edit/main/pick
function ckr_utils:guis/marker_edit/aim
execute if score @s ckr_route_tool matches 1 unless data storage iframe:io sel.components."minecraft:custom_data"{button:1b} run function ckr_utils:guis/marker_edit/unpend
execute if score @s ckr_route_tool matches 3 unless data storage iframe:io sel.components."minecraft:custom_data"{button:3b} run function ckr_utils:guis/marker_edit/unpend

execute at @s run function ckr_utils:guis/marker_edit/_render

# 只处理按下右键的第一刻。iframe_crc_state 刚按下为 2，长按为 3，松开为 1
execute unless score @s iframe_crc_state matches 2 run return 0

scoreboard players set @s ckr_route_step 0
execute if data storage iframe:io sel.components."minecraft:custom_data"{button:1b} run return run function ckr_utils:guis/marker_edit/main/connect
execute if data storage iframe:io sel.components."minecraft:custom_data"{button:3b} run return run function ckr_utils:guis/marker_edit/main/disconnect
execute if data storage iframe:io sel.components."minecraft:custom_data"{button:4b} run return run function ckr_utils:guis/marker_edit/main/set_start
execute if data storage iframe:io sel.components."minecraft:custom_data"{button:5b} run return run function ckr_utils:guis/marker_edit/_build
execute if data storage iframe:io sel.components."minecraft:custom_data"{button:6b} run return run function ckr_utils:guis/marker_edit/_restore
execute if data storage iframe:io sel.components."minecraft:custom_data"{button:8b} run return run function ckr_utils:guis/marker_edit/main/exit
