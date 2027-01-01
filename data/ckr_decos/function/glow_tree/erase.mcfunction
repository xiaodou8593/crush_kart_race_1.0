#ckr_decos:glow_tree/erase
# ckr_decos:glow_tree/_delete_display调用
# 围绕树根旋转，保持树干的位置固定

execute if score tree_shape int matches 0 if score rotation int matches 0 run return run place template ckr_decos:glow_tree/clear_0 ~-7 ~-10 ~-6 none none 1 0 strict
execute if score tree_shape int matches 0 if score rotation int matches 1 run return run place template ckr_decos:glow_tree/clear_0 ~6 ~-10 ~-7 clockwise_90 none 1 0 strict
execute if score tree_shape int matches 0 if score rotation int matches 2 run return run place template ckr_decos:glow_tree/clear_0 ~7 ~-10 ~6 180 none 1 0 strict
execute if score tree_shape int matches 0 if score rotation int matches 3 run return run place template ckr_decos:glow_tree/clear_0 ~-6 ~-10 ~7 counterclockwise_90 none 1 0 strict

execute if score tree_shape int matches 1 if score rotation int matches 0 run return run place template ckr_decos:glow_tree/clear_1 ~-13 ~-12 ~-10 none none 1 0 strict
execute if score tree_shape int matches 1 if score rotation int matches 1 run return run place template ckr_decos:glow_tree/clear_1 ~10 ~-12 ~-13 clockwise_90 none 1 0 strict
execute if score tree_shape int matches 1 if score rotation int matches 2 run return run place template ckr_decos:glow_tree/clear_1 ~13 ~-12 ~10 180 none 1 0 strict
execute if score tree_shape int matches 1 if score rotation int matches 3 run return run place template ckr_decos:glow_tree/clear_1 ~-10 ~-12 ~13 counterclockwise_90 none 1 0 strict

execute if score tree_shape int matches 2 if score rotation int matches 0 run return run place template ckr_decos:glow_tree/clear_2 ~-12 ~-14 ~-11 none none 1 0 strict
execute if score tree_shape int matches 2 if score rotation int matches 1 run return run place template ckr_decos:glow_tree/clear_2 ~11 ~-14 ~-12 clockwise_90 none 1 0 strict
execute if score tree_shape int matches 2 if score rotation int matches 2 run return run place template ckr_decos:glow_tree/clear_2 ~12 ~-14 ~11 180 none 1 0 strict
execute if score tree_shape int matches 2 if score rotation int matches 3 run return run place template ckr_decos:glow_tree/clear_2 ~-11 ~-14 ~12 counterclockwise_90 none 1 0 strict

execute if score tree_shape int matches 3 if score rotation int matches 0 run return run place template ckr_decos:glow_tree/clear_3 ~-9 ~-17 ~-14 none none 1 0 strict
execute if score tree_shape int matches 3 if score rotation int matches 1 run return run place template ckr_decos:glow_tree/clear_3 ~14 ~-17 ~-9 clockwise_90 none 1 0 strict
execute if score tree_shape int matches 3 if score rotation int matches 2 run return run place template ckr_decos:glow_tree/clear_3 ~9 ~-17 ~14 180 none 1 0 strict
execute if score tree_shape int matches 3 if score rotation int matches 3 run return run place template ckr_decos:glow_tree/clear_3 ~-14 ~-17 ~9 counterclockwise_90 none 1 0 strict

execute if score tree_shape int matches 4 if score rotation int matches 0 run return run place template ckr_decos:glow_tree/clear_4 ~-14 ~-14 ~-10 none none 1 0 strict
execute if score tree_shape int matches 4 if score rotation int matches 1 run return run place template ckr_decos:glow_tree/clear_4 ~10 ~-14 ~-14 clockwise_90 none 1 0 strict
execute if score tree_shape int matches 4 if score rotation int matches 2 run return run place template ckr_decos:glow_tree/clear_4 ~14 ~-14 ~10 180 none 1 0 strict
execute if score tree_shape int matches 4 if score rotation int matches 3 run return run place template ckr_decos:glow_tree/clear_4 ~-10 ~-14 ~14 counterclockwise_90 none 1 0 strict

execute if score tree_shape int matches 5 if score rotation int matches 0 run return run place template ckr_decos:glow_tree/clear_5 ~-14 ~-13 ~-10 none none 1 0 strict
execute if score tree_shape int matches 5 if score rotation int matches 1 run return run place template ckr_decos:glow_tree/clear_5 ~10 ~-13 ~-14 clockwise_90 none 1 0 strict
execute if score tree_shape int matches 5 if score rotation int matches 2 run return run place template ckr_decos:glow_tree/clear_5 ~14 ~-13 ~10 180 none 1 0 strict
execute if score tree_shape int matches 5 if score rotation int matches 3 run return run place template ckr_decos:glow_tree/clear_5 ~-10 ~-13 ~14 counterclockwise_90 none 1 0 strict

execute if score tree_shape int matches 6 if score rotation int matches 0 run return run place template ckr_decos:glow_tree/clear_6 ~-5 ~-9 ~-5 none none 1 0 strict
execute if score tree_shape int matches 6 if score rotation int matches 1 run return run place template ckr_decos:glow_tree/clear_6 ~5 ~-9 ~-5 clockwise_90 none 1 0 strict
execute if score tree_shape int matches 6 if score rotation int matches 2 run return run place template ckr_decos:glow_tree/clear_6 ~5 ~-9 ~5 180 none 1 0 strict
execute if score tree_shape int matches 6 if score rotation int matches 3 run return run place template ckr_decos:glow_tree/clear_6 ~-5 ~-9 ~5 counterclockwise_90 none 1 0 strict

execute if score tree_shape int matches 7 if score rotation int matches 0 run return run place template ckr_decos:glow_tree/clear_7 ~-4 ~-8 ~-4 none none 1 0 strict
execute if score tree_shape int matches 7 if score rotation int matches 1 run return run place template ckr_decos:glow_tree/clear_7 ~4 ~-8 ~-4 clockwise_90 none 1 0 strict
execute if score tree_shape int matches 7 if score rotation int matches 2 run return run place template ckr_decos:glow_tree/clear_7 ~4 ~-8 ~4 180 none 1 0 strict
execute if score tree_shape int matches 7 if score rotation int matches 3 run return run place template ckr_decos:glow_tree/clear_7 ~-4 ~-8 ~4 counterclockwise_90 none 1 0 strict

execute if score tree_shape int matches 8 if score rotation int matches 0 run return run place template ckr_decos:glow_tree/clear_8 ~-7 ~-10 ~-6 none none 1 0 strict
execute if score tree_shape int matches 8 if score rotation int matches 1 run return run place template ckr_decos:glow_tree/clear_8 ~6 ~-10 ~-7 clockwise_90 none 1 0 strict
execute if score tree_shape int matches 8 if score rotation int matches 2 run return run place template ckr_decos:glow_tree/clear_8 ~7 ~-10 ~6 180 none 1 0 strict
execute if score tree_shape int matches 8 if score rotation int matches 3 run return run place template ckr_decos:glow_tree/clear_8 ~-6 ~-10 ~7 counterclockwise_90 none 1 0 strict

execute if score tree_shape int matches 9 if score rotation int matches 0 run return run place template ckr_decos:glow_tree/clear_9 ~-13 ~-12 ~-10 none none 1 0 strict
execute if score tree_shape int matches 9 if score rotation int matches 1 run return run place template ckr_decos:glow_tree/clear_9 ~10 ~-12 ~-13 clockwise_90 none 1 0 strict
execute if score tree_shape int matches 9 if score rotation int matches 2 run return run place template ckr_decos:glow_tree/clear_9 ~13 ~-12 ~10 180 none 1 0 strict
execute if score tree_shape int matches 9 if score rotation int matches 3 run return run place template ckr_decos:glow_tree/clear_9 ~-10 ~-12 ~13 counterclockwise_90 none 1 0 strict

execute if score tree_shape int matches 10 if score rotation int matches 0 run return run place template ckr_decos:glow_tree/clear_10 ~-12 ~-14 ~-11 none none 1 0 strict
execute if score tree_shape int matches 10 if score rotation int matches 1 run return run place template ckr_decos:glow_tree/clear_10 ~11 ~-14 ~-12 clockwise_90 none 1 0 strict
execute if score tree_shape int matches 10 if score rotation int matches 2 run return run place template ckr_decos:glow_tree/clear_10 ~12 ~-14 ~11 180 none 1 0 strict
execute if score tree_shape int matches 10 if score rotation int matches 3 run return run place template ckr_decos:glow_tree/clear_10 ~-11 ~-14 ~12 counterclockwise_90 none 1 0 strict

execute if score tree_shape int matches 11 if score rotation int matches 0 run return run place template ckr_decos:glow_tree/clear_11 ~-9 ~-17 ~-14 none none 1 0 strict
execute if score tree_shape int matches 11 if score rotation int matches 1 run return run place template ckr_decos:glow_tree/clear_11 ~14 ~-17 ~-9 clockwise_90 none 1 0 strict
execute if score tree_shape int matches 11 if score rotation int matches 2 run return run place template ckr_decos:glow_tree/clear_11 ~9 ~-17 ~14 180 none 1 0 strict
execute if score tree_shape int matches 11 if score rotation int matches 3 run return run place template ckr_decos:glow_tree/clear_11 ~-14 ~-17 ~9 counterclockwise_90 none 1 0 strict

execute if score tree_shape int matches 12 if score rotation int matches 0 run return run place template ckr_decos:glow_tree/clear_12 ~-14 ~-14 ~-10 none none 1 0 strict
execute if score tree_shape int matches 12 if score rotation int matches 1 run return run place template ckr_decos:glow_tree/clear_12 ~10 ~-14 ~-14 clockwise_90 none 1 0 strict
execute if score tree_shape int matches 12 if score rotation int matches 2 run return run place template ckr_decos:glow_tree/clear_12 ~14 ~-14 ~10 180 none 1 0 strict
execute if score tree_shape int matches 12 if score rotation int matches 3 run return run place template ckr_decos:glow_tree/clear_12 ~-10 ~-14 ~14 counterclockwise_90 none 1 0 strict

execute if score tree_shape int matches 13 if score rotation int matches 0 run return run place template ckr_decos:glow_tree/clear_13 ~-14 ~-13 ~-10 none none 1 0 strict
execute if score tree_shape int matches 13 if score rotation int matches 1 run return run place template ckr_decos:glow_tree/clear_13 ~10 ~-13 ~-14 clockwise_90 none 1 0 strict
execute if score tree_shape int matches 13 if score rotation int matches 2 run return run place template ckr_decos:glow_tree/clear_13 ~14 ~-13 ~10 180 none 1 0 strict
execute if score tree_shape int matches 13 if score rotation int matches 3 run return run place template ckr_decos:glow_tree/clear_13 ~-10 ~-13 ~14 counterclockwise_90 none 1 0 strict

execute if score tree_shape int matches 14 if score rotation int matches 0 run return run place template ckr_decos:glow_tree/clear_14 ~-5 ~-9 ~-5 none none 1 0 strict
execute if score tree_shape int matches 14 if score rotation int matches 1 run return run place template ckr_decos:glow_tree/clear_14 ~5 ~-9 ~-5 clockwise_90 none 1 0 strict
execute if score tree_shape int matches 14 if score rotation int matches 2 run return run place template ckr_decos:glow_tree/clear_14 ~5 ~-9 ~5 180 none 1 0 strict
execute if score tree_shape int matches 14 if score rotation int matches 3 run return run place template ckr_decos:glow_tree/clear_14 ~-5 ~-9 ~5 counterclockwise_90 none 1 0 strict

execute if score tree_shape int matches 15 if score rotation int matches 0 run return run place template ckr_decos:glow_tree/clear_15 ~-4 ~-8 ~-4 none none 1 0 strict
execute if score tree_shape int matches 15 if score rotation int matches 1 run return run place template ckr_decos:glow_tree/clear_15 ~4 ~-8 ~-4 clockwise_90 none 1 0 strict
execute if score tree_shape int matches 15 if score rotation int matches 2 run return run place template ckr_decos:glow_tree/clear_15 ~4 ~-8 ~4 180 none 1 0 strict
execute if score tree_shape int matches 15 if score rotation int matches 3 run return run place template ckr_decos:glow_tree/clear_15 ~-4 ~-8 ~4 counterclockwise_90 none 1 0 strict
