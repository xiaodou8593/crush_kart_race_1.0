#ckr_utils:constructors/spawn_water/blossom/anchor
# ckr_utils:constructors/spawn_water/blossom/next调用

$execute positioned $(x) $(y) $(z) facing $(cx) ~ $(cz) if loaded ~ ~ ~ run function ckr_utils:constructors/spawn_water/blossom/rim
$execute if score temp_depth int matches 6.. positioned $(x) $(bed) $(z) facing $(cx) ~ $(cz) if loaded ~ ~ ~ run function ckr_utils:constructors/spawn_water/blossom/deep