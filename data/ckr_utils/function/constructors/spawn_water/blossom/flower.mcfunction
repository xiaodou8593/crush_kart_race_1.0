#ckr_utils:constructors/spawn_water/blossom/flower
# ckr_utils:constructors/spawn_water/blossom/trail调用

execute unless loaded ~-6 ~ ~-6 run return fail
execute unless loaded ~6 ~ ~6 run return fail
execute unless loaded ~-6 ~ ~6 run return fail
execute unless loaded ~6 ~ ~-6 run return fail

# 暗色剪影
fill ~-1 ~ ~-6 ~1 ~ ~-1 minecraft:dark_prismarine replace minecraft:stone
fill ~-2 ~ ~-5 ~2 ~ ~-2 minecraft:dark_prismarine replace minecraft:stone
fill ~-6 ~ ~-2 ~6 ~ ~ minecraft:dark_prismarine replace minecraft:stone
fill ~-5 ~ ~-3 ~-3 ~ ~1 minecraft:dark_prismarine replace minecraft:stone
fill ~3 ~ ~-3 ~5 ~ ~1 minecraft:dark_prismarine replace minecraft:stone
fill ~-4 ~ ~1 ~4 ~ ~4 minecraft:dark_prismarine replace minecraft:stone
fill ~-3 ~ ~5 ~-1 ~ ~5 minecraft:dark_prismarine replace minecraft:stone
fill ~1 ~ ~5 ~3 ~ ~5 minecraft:dark_prismarine replace minecraft:stone

# 粉色花瓣
fill ~-1 ~ ~-4 ~1 ~ ~-2 minecraft:pink_concrete replace minecraft:dark_prismarine
fill ~-5 ~ ~-1 ~5 ~ ~ minecraft:pink_concrete replace minecraft:dark_prismarine
fill ~-4 ~ ~-2 ~-3 ~ ~ minecraft:pink_concrete replace minecraft:dark_prismarine
fill ~3 ~ ~-2 ~4 ~ ~ minecraft:pink_concrete replace minecraft:dark_prismarine
fill ~-3 ~ ~2 ~-1 ~ ~4 minecraft:pink_concrete replace minecraft:dark_prismarine
fill ~1 ~ ~2 ~3 ~ ~4 minecraft:pink_concrete replace minecraft:dark_prismarine
fill ~-2 ~ ~1 ~2 ~ ~1 minecraft:pink_concrete replace minecraft:dark_prismarine

# 黄色花蕊
fill ~-1 ~ ~-1 ~1 ~ ~1 minecraft:yellow_terracotta replace minecraft:pink_concrete
fill ~ ~ ~-1 ~ ~ ~-1 minecraft:ochre_froglight replace minecraft:yellow_terracotta
fill ~-1 ~ ~ ~1 ~ ~ minecraft:ochre_froglight replace minecraft:yellow_terracotta
fill ~ ~ ~1 ~ ~ ~1 minecraft:ochre_froglight replace minecraft:yellow_terracotta

# 珠光点缀
fill ~ ~ ~-5 ~ ~ ~-5 minecraft:pearlescent_froglight replace minecraft:dark_prismarine
fill ~-5 ~ ~-1 ~-5 ~ ~-1 minecraft:pearlescent_froglight replace minecraft:pink_concrete
fill ~5 ~ ~-1 ~5 ~ ~-1 minecraft:pearlescent_froglight replace minecraft:pink_concrete
fill ~-2 ~ ~4 ~-2 ~ ~4 minecraft:pearlescent_froglight replace minecraft:pink_concrete
fill ~2 ~ ~4 ~2 ~ ~4 minecraft:pearlescent_froglight replace minecraft:pink_concrete

# 白花路线将粉色花瓣换成方解石
execute if score stemp_arc int matches 20 run fill ~-5 ~ ~-5 ~5 ~ ~5 minecraft:calcite replace minecraft:pink_concrete