#ckr_utils:guis/marker_edit/_render
# 用白线显示整条路线，在玩家附近画方向箭头
# 执行者为编辑玩家，执行位置在玩家脚下

# 白线每 12 刻刷新一次。箭头分 4 组，每刻画一组
scoreboard players remove @s ckr_route_step 1
execute store success score temp_lines int if score @s ckr_route_step matches ..0
execute if score temp_lines int matches 1 run scoreboard players set @s ckr_route_step 12
scoreboard players operation temp_phase int = @s ckr_route_step
scoreboard players operation temp_phase int %= 4 int
scoreboard players set temp_arrow int 1
scoreboard players set temp_group int 0
tag @s add ckr_route_view
# 其他渲染器也使用这些参数，画完后恢复
data modify storage ckr_utils:io temp_render set value {}
data modify storage ckr_utils:io temp_render.render_command set from storage math:io render_command
data modify storage ckr_utils:io temp_render.rgb_list set from storage math:io rgb_list
data modify storage ckr_utils:io temp_render.duration set from storage math:io duration
# math:vec 已把每个粒子的位置写入 math:io xyz，画箭头时直接读取
data modify storage math:io rgb_list set value [0.10196f,1.0f,0.76078f]
data modify storage math:io duration set value 5
data modify storage math:io render_command set value "function math:rgb/render_command with storage math:io {}"

# 离玩家 20 格内的端点要画箭头。端点离中点最远 24 格，所以先查 44 格内的中点
execute if score temp_lines int matches 1 as @e[type=marker,tag=ckr_route_segment,tag=!vp_instance] run function ckr_utils:guis/marker_edit/render/group
execute if score temp_lines int matches 0 as @e[type=marker,tag=ckr_route_segment,tag=!vp_instance,distance=..44.001] if score @s ckr_route_step = temp_phase int run function ckr_utils:guis/marker_edit/render/segment

execute as 0-0-0-0-0 in minecraft:overworld run tp @s 0 0 0 0 0
tag @s remove ckr_route_view
data remove storage math:io render_command
data remove storage math:io rgb_list
data remove storage math:io duration
data modify storage math:io render_command set from storage ckr_utils:io temp_render.render_command
data modify storage math:io rgb_list set from storage ckr_utils:io temp_render.rgb_list
data modify storage math:io duration set from storage ckr_utils:io temp_render.duration
data remove storage ckr_utils:io temp_render
