scoreboard players remove temp_trees int 1
execute if block ~ ~ ~ moss_block run setblock ~ ~ ~ grass_block
place feature minecraft:cherry ~ ~1 ~
# 树下的暖色地灯与花簇，不放置额外实体。
execute if block ~ ~1 ~ cherry_log if block ~1 ~ ~1 grass_block run setblock ~1 ~ ~1 ochre_froglight
execute if block ~ ~1 ~ cherry_log positioned ~ ~ ~2 run function ckr_utils:constructors/spawn_water/blossom/petals
