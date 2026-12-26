#ckr_utils:test/track_2/fill_trees_main
# ckr_utils:test/track_2/fill_trees异步调用

execute as @e[tag=ckr_utils_track_2_tree_place,limit=1] at @s run function ckr_utils:test/track_2/fill_trees_place

execute unless entity @e[tag=ckr_utils_track_2_tree_place,limit=1] run return fail
schedule function ckr_utils:test/track_2/fill_trees_main 1t replace