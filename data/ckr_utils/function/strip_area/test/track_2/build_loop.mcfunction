#ckr_utils:strip_area/test/track_2/build_loop
# ckr_utils:strip_area/test/track_2/build调用

# 生成潜影贝
data modify entity @s Pos set from storage math:io list[0].coord_1
execute at @s run summon minecraft:shulker ~ ~ ~
data modify entity @s Pos set from storage math:io list[0].coord_2
execute at @s run summon minecraft:shulker ~ ~ ~

data remove storage math:io list[0]
execute if data storage math:io list[0] run function ckr_utils:strip_area/test/track_2/build_loop