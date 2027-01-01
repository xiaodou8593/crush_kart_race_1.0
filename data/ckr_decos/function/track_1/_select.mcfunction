#ckr_decos:track_1/_select
# 只给路面布局与荧光森林一致的本局构造器启用专用模型
# 传入本局的 spawn_decos 实例为执行者
# 匹配时给装饰构造器加 ckr_forest_decos，给平路和坡道构造器加 ckr_track_1_build

execute unless data storage ckr_game:io list_tracks[0].id run return fail
data modify storage ckr_decos:io temp_track_id set from storage ckr_game:io list_tracks[0].id
execute store success score temp_match int if data storage ckr_decos:io {temp_track_id:"glowing_forest"}
data remove storage ckr_decos:io temp_track_id
execute unless score temp_match int matches 1 run return fail
execute unless entity @e[tag=vp_constructor,tag=spawn_planes,scores={planes_cnt=10,vp_progress=0},limit=1] run return fail
execute unless entity @e[tag=vp_constructor,tag=spawn_slopes,scores={slopes_cnt=13,vp_progress=0},limit=1] run return fail

# 只有这次开局跳过换装，构造器照常读取赛道原始数据
execute if data storage ckr_decos:io {track_1_classic:1b} run return run data remove storage ckr_decos:io track_1_classic
execute if data storage ckr_decos:io {disable_track_1:1b} run return fail

# 模型按顺序对应路面。用 data modify 的成功值检查内容和顺序，列表相同时成功值为 0
execute unless data storage ckr_game:io list_tracks[0].plane_plates[0] run return fail
data modify storage ckr_decos:io temp_track_1_plates set value [{base_layer: 1.0d, chunk_range: [0.0d, 1.0d, 1.0d, 7.0d], nvec: [0.0d, 1.0d, 0.0d], range: [4.0d, 28.5d, 23.0d, 116.5d], y: 6.0d}, {base_layer: 1.0d, chunk_range: [-4.0d, 7.0d, 1.0d, 8.0d], nvec: [0.0d, 1.0d, 0.0d], range: [-52.0d, 116.5d, 23.0d, 135.5d], y: 6.0d}, {base_layer: 1.0d, chunk_range: [-10.0d, -1.0d, -9.0d, 8.0d], nvec: [0.0d, 1.0d, 0.0d], range: [-156.0d, -2.5d, -137.0d, 135.5d], y: 26.0d}, {base_layer: 1.0d, chunk_range: [-11.0d, -5.0d, -8.0d, -1.0d], nvec: [0.0d, 1.0d, 0.0d], range: [-176.0d, -64.5d, -117.0d, -7.5d], y: 22.0d}, {base_layer: 1.0d, chunk_range: [-9.0d, -8.0d, -8.0d, -7.0d], nvec: [0.0d, 1.0d, 0.0d], range: [-142.0d, -121.5d, -123.0d, -102.5d], y: 34.0d}, {base_layer: 1.0d, chunk_range: [-11.0d, -10.0d, -6.0d, -8.0d], nvec: [0.0d, 1.0d, 0.0d], range: [-170.0d, -150.5d, -82.0d, -121.5d], y: 49.0d}, {base_layer: 1.0d, chunk_range: [-6.0d, -10.0d, 1.0d, -7.0d], nvec: [0.0d, 1.0d, 0.0d], range: [-82.0d, -150.5d, 24.0d, -102.5d], y: 49.0d}, {base_layer: 1.0d, chunk_range: [10.0d, -10.0d, 13.0d, -7.0d], nvec: [0.0d, 1.0d, 0.0d], range: [172.0d, -150.5d, 212.0d, -110.5d], y: 23.0d}, {base_layer: 1.0d, chunk_range: [12.0d, -7.0d, 13.0d, -3.0d], nvec: [0.0d, 1.0d, 0.0d], range: [193.0d, -110.5d, 212.0d, -46.5d], y: 23.0d}, {base_layer: 1.0d, chunk_range: [8.0d, -5.0d, 9.0d, 3.0d], nvec: [0.0d, 1.0d, 0.0d], range: [133.0d, -65.5d, 157.0d, 53.5d], y: 29.0d}]
execute store success score temp_changed int run data modify storage ckr_decos:io temp_track_1_plates set from storage ckr_game:io list_tracks[0].plane_plates
data remove storage ckr_decos:io temp_track_1_plates
execute if score temp_changed int matches 1 run return fail

execute unless data storage ckr_game:io list_tracks[0].slope_plates[0] run return fail
data modify storage ckr_decos:io temp_track_1_plates set value [{base_layer: 1.0d, chunk_range: [-5.0d, 7.0d, -4.0d, 8.0d], coord: [-52.0d, 6.0d, 116.5d], module_prefix: "vve:slope_xn/", nvec: [0.1241d, 0.9922000000000001d, 0.0d], size: [19.0d, 16.0d, 2.0d]}, {base_layer: 1.0d, chunk_range: [-6.0d, 7.0d, -5.0d, 8.0d], coord: [-68.0d, 8.0d, 116.5d], module_prefix: "vve:slope_xn/", nvec: [0.2822d, 0.9593d, 0.0d], size: [19.0d, 17.0d, 5.0d]}, {base_layer: 1.0d, chunk_range: [-7.0d, 7.0d, -6.0d, 8.0d], coord: [-85.0d, 13.0d, 116.5d], module_prefix: "vve:slope_xn/", nvec: [0.44720000000000004d, 0.8943000000000001d, 0.0d], size: [19.0d, 16.0d, 8.0d]}, {base_layer: 1.0d, chunk_range: [-8.0d, 7.0d, -7.0d, 8.0d], coord: [-101.0d, 21.0d, 116.5d], module_prefix: "vve:slope_xn/", nvec: [0.158d, 0.9874d, 0.0d], size: [19.0d, 25.0d, 4.0d]}, {base_layer: 1.0d, chunk_range: [-9.0d, 7.0d, -8.0d, 8.0d], coord: [-126.0d, 25.0d, 116.5d], module_prefix: "vve:slope_xn/", nvec: [0.09050000000000001d, 0.9958d, 0.0d], size: [19.0d, 11.0d, 1.0d]}, {base_layer: 1.0d, chunk_range: [-9.0d, -1.0d, -8.0d, 7.0d], coord: [-137.0d, 26.0d, -2.5d], module_prefix: "vve:slope_xp/", nvec: [-0.5148d, 0.8574d, 0.0d], size: [119.0d, 20.0d, 12.0d]}, {base_layer: 1.0d, chunk_range: [-11.0d, -1.0d, -10.0d, 7.0d], coord: [-156.0d, 26.0d, -2.5d], module_prefix: "vve:slope_xn/", nvec: [0.5145000000000001d, 0.8574d, 0.0d], size: [119.0d, 20.0d, 12.0d]}, {base_layer: 1.0d, chunk_range: [-9.0d, -7.0d, -8.0d, -5.0d], coord: [-142.0d, 22.0d, -64.5d], module_prefix: "vve:slope_zn/", nvec: [0.0d, 0.9535d, 0.30110000000000003d], size: [19.0d, 38.0d, 12.0d]}, {base_layer: 1.0d, chunk_range: [-8.0d, -8.0d, -6.0d, -7.0d], coord: [-123.0d, 34.0d, -121.5d], module_prefix: "vve:slope_xp/", nvec: [-0.3437d, 0.9390000000000001d, 0.0d], size: [19.0d, 41.0d, 15.0d]}, {base_layer: 1.0d, chunk_range: [-11.0d, -8.0d, -10.0d, -5.0d], coord: [-170.0d, 22.0d, -64.5d], module_prefix: "vve:slope_zn/", nvec: [0.0d, 0.9037000000000001d, 0.42810000000000004d], size: [19.0d, 57.0d, 27.0d]}, {base_layer: 1.0d, chunk_range: [1.0d, -10.0d, 3.0d, -7.0d], coord: [24.0d, 49.0d, -150.5d], module_prefix: "vve:slope_xp/", nvec: [-0.3164d, 0.9486d, 0.0d], size: [48.0d, 36.0d, 12.0d]}, {base_layer: 1.0d, chunk_range: [9.0d, -5.0d, 12.0d, -3.0d], coord: [193.0d, 23.0d, -65.5d], module_prefix: "vve:slope_xn/", nvec: [0.16440000000000002d, 0.9863000000000001d, 0.0d], size: [19.0d, 36.0d, 6.0d]}, {base_layer: 1.0d, chunk_range: [7.0d, 1.0d, 8.0d, 3.0d], coord: [133.0d, 29.0d, 19.5d], module_prefix: "vve:slope_xn/", nvec: [0.2169d, 0.9761000000000001d, 0.0d], size: [34.0d, 18.0d, 4.0d]}]
execute store success score temp_changed int run data modify storage ckr_decos:io temp_track_1_plates set from storage ckr_game:io list_tracks[0].slope_plates
data remove storage ckr_decos:io temp_track_1_plates
execute if score temp_changed int matches 1 run return fail

# 路面碰撞由 VVE 计算，平路和坡道分别加载荧光森林模型
execute unless data storage ckr_decos:class glow_tree_plate run function ckr_decos:glow_tree/init
execute unless data storage ckr_decos:class track_1_trees[0] run function ckr_decos:track_1/init
tag @s add ckr_forest_decos
tag @e[tag=vp_constructor,tag=spawn_planes,scores={planes_cnt=10,vp_progress=0},limit=1] add ckr_track_1_build
tag @e[tag=vp_constructor,tag=spawn_slopes,scores={slopes_cnt=13,vp_progress=0},limit=1] add ckr_track_1_build
