#ckr_utils:test/track_2/fill_trees_place
# ckr_utils:test/track_2/fill_trees_main调用

execute unless blocks ~-5 ~-5 ~-5 ~5 ~40 ~5 -300000 -64 0 all run return run kill @s
summon minecraft:shulker ~ ~ ~ {Tags:["ckr_tree_1_point"]}
execute as @p run function ckr_utils:guis/deco_edit/place_tree_1

kill @s