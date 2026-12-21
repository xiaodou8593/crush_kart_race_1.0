#ckr_utils:strip_area/test/shift_vec

data modify storage ckr_utils:io list set value [{chunk_range: [6.0d, 8.0d, 7.0d, 10.0d], coord: [112.5d, -23.0d, 151.0d], size: [1.0d, 3.0d, 12.5d], run_func: "ckr_utils:strip_area/funcs/d", respawn_pos: [124.5d, -26.0d, 149.5d], index: 4}, {chunk_range: [-3.0d, 2.0d, -1.0d, 2.0d], coord: [-26.5d, 18.5d, 42.5d], size: [15.0d, 3.5d, 1.0d], run_func: "ckr_utils:strip_area/funcs/a", respawn_pos: [-25.5d, 15.0d, 52.5d], index: 0}, {chunk_range: [-9.0d, 13.0d, -8.0d, 13.0d], coord: [-131.0d, 14.5d, 221.5d], size: [12.5d, 3.5d, 1.0d], run_func: "ckr_utils:strip_area/funcs/a", respawn_pos: [-160.5d, 11.0d, 208.5d], index: 1}, {chunk_range: [-4.0d, 22.0d, -4.0d, 23.0d], coord: [-56.5d, 62.5d, 364.0d], size: [1.0d, 3.5d, 9.5d], run_func: "ckr_utils:strip_area/funcs/e", respawn_pos: [-47.5d, 59.0d, 363.5d], index: 2}, {chunk_range: [-5.0d, 5.0d, -4.0d, 5.0d], coord: [-62.5d, 47.5d, 90.5d], size: [10.0d, 4.5d, 1.0d], run_func: "ckr_utils:strip_area/funcs/a", respawn_pos: [-62.5d, 43.0d, 81.5d], index: 3}]

execute store result score vec_x int run data get storage vp_core:io field_center[0] 10000
execute store result score vec_y int run data get storage vp_core:io field_center[1] 10000
execute store result score vec_z int run data get storage vp_core:io field_center[2] 10000
scoreboard players operation vec_x int *= -1 int
scoreboard players operation vec_y int *= -1 int
scoreboard players operation vec_z int *= -1 int

execute store result score loop int run data get storage ckr_utils:io list
execute if score loop int matches 1.. run function ckr_utils:strip_area/test/shift_vec_loop

tellraw @a {"nbt":"list","storage":"ckr_utils:io"}