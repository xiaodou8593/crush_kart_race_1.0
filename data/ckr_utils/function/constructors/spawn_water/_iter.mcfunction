#ckr_utils:constructors/spawn_water/_iter
# 临时对象运行一次构造迭代
# 输出entity @e[tag=vp_instance]

data modify storage vp_core:io temp_state set from storage vp_core:io constructor_state
execute if data storage vp_core:io {temp_state:"shifting"} run function ckr_utils:constructors/spawn_water/shifting
execute if data storage vp_core:io {temp_state:"sampling"} run function ckr_utils:constructors/spawn_water/sampling
execute if data storage vp_core:io {temp_state:"polyline"} run function ckr_utils:constructors/spawn_water/polyline
execute if data storage vp_core:io {temp_state:"center_rec_stone"} run function ckr_utils:constructors/spawn_water/center_rec_stone
execute if data storage vp_core:io {temp_state:"dfs_1"} run function ckr_utils:constructors/spawn_water/dfs_1
execute if data storage vp_core:io {temp_state:"dfs_2"} run function ckr_utils:constructors/spawn_water/dfs_2
execute if data storage vp_core:io {temp_state:"dfs_3"} run function ckr_utils:constructors/spawn_water/dfs_3
execute if data storage vp_core:io {temp_state:"dfs_4"} run function ckr_utils:constructors/spawn_water/dfs_4
execute if data storage vp_core:io {temp_state:"center_rec_water"} run function ckr_utils:constructors/spawn_water/center_rec_water
execute if data storage vp_core:io {temp_state:"polyline_stone"} run function ckr_utils:constructors/spawn_water/polyline_stone
execute if data storage vp_core:io {temp_state:"outer_sampling"} run function ckr_utils:constructors/spawn_water/outer_sampling
execute if data storage vp_core:io {temp_state:"outer_polyline"} run function ckr_utils:constructors/spawn_water/outer_polyline
execute if data storage vp_core:io {temp_state:"beach"} run function ckr_utils:constructors/spawn_water/beach
execute if data storage vp_core:io {temp_state:"outer_polyline_air"} run function ckr_utils:constructors/spawn_water/outer_polyline_air
execute if data storage vp_core:io {temp_state:"blossom"} run function ckr_utils:constructors/spawn_water/blossom/tick
execute if data storage vp_core:io {temp_state:"over"} run scoreboard players set vp_progress int 100
