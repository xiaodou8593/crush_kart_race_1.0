# 在水平面朝向湖心：局部 +Z 入水，-Z 上岸。用位置上下文，不挪动世界实体。
$execute positioned $(x) $(y) $(z) facing $(cx) ~ $(cz) if loaded ~ ~ ~ run function ckr_utils:constructors/spawn_water/blossom/rim
$execute if score temp_depth int matches 6.. positioned $(x) $(bed) $(z) facing $(cx) ~ $(cz) if loaded ~ ~ ~ run function ckr_utils:constructors/spawn_water/blossom/deep
