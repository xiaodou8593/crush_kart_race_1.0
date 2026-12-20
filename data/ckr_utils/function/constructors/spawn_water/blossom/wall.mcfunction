# 不改水线。墙面作双色分层，零星悬出的浅台仅在岸边，顶上留出至少四格水。
fill ~-2 ~-9 ~-2 ~2 ~-6 ~2 tuff replace stone
fill ~-2 ~-5 ~-2 ~2 ~-3 ~2 andesite replace stone
execute if score stemp_arc int matches 0..5 run fill ~-2 ~-4 ~-2 ~2 ~-3 ~2 calcite replace andesite
execute if score stemp_arc int matches 6..10 run fill ~-2 ~-8 ~-2 ~2 ~-7 ~2 prismarine replace tuff
execute if score stemp_arc int matches 0..8 run function ckr_utils:constructors/spawn_water/blossom/shelf
execute if score stemp_arc int matches 19..22 run function ckr_utils:constructors/spawn_water/blossom/shelf
execute if score stemp_arc int matches 3 run fill ~-1 ~-4 ~-1 ~1 ~-4 ~1 pearlescent_froglight replace calcite
execute if score stemp_arc int matches 20 run fill ~-1 ~-4 ~-1 ~1 ~-4 ~1 sea_lantern replace andesite
