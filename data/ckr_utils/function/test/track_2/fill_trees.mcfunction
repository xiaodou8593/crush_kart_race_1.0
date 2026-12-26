#ckr_utils:test/track_2/fill_trees
# 聊天栏调用

scoreboard players set inp int 800
function vp_core:utils/_rand_points
tag @e[tag=result] add ckr_utils_track_2_tree_place

schedule function ckr_utils:test/track_2/fill_trees_main 1t replace