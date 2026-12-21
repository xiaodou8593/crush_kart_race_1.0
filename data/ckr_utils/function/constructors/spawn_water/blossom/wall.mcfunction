#ckr_utils:constructors/spawn_water/blossom/wall
# ckr_utils:constructors/spawn_water/blossom/rim调用

# 墙面分层
fill ~-2 ~-9 ~-2 ~2 ~-6 ~2 minecraft:tuff replace minecraft:stone
fill ~-2 ~-5 ~-2 ~2 ~-3 ~2 minecraft:andesite replace minecraft:stone
execute if score stemp_arc int matches 0..5 run fill ~-2 ~-4 ~-2 ~2 ~-3 ~2 minecraft:calcite replace minecraft:andesite
execute if score stemp_arc int matches 6..10 run fill ~-2 ~-8 ~-2 ~2 ~-7 ~2 minecraft:prismarine replace minecraft:tuff

# 岸壁浅台
execute if score stemp_arc int matches 0..8 run function ckr_utils:constructors/spawn_water/blossom/shelf
execute if score stemp_arc int matches 19..22 run function ckr_utils:constructors/spawn_water/blossom/shelf

# 灯带
execute if score stemp_arc int matches 3 run fill ~-1 ~-4 ~-1 ~1 ~-4 ~1 minecraft:pearlescent_froglight replace minecraft:calcite
execute if score stemp_arc int matches 20 run fill ~-1 ~-4 ~-1 ~1 ~-4 ~1 minecraft:sea_lantern replace minecraft:andesite