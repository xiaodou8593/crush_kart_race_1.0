# 五瓣湖底嵌画：暗色剪影、两色花瓣、发光蕊。仅替换湖底石层，不立穿行障碍。
execute unless loaded ~-6 ~ ~-6 run return fail
execute unless loaded ~6 ~ ~6 run return fail
execute unless loaded ~-6 ~ ~6 run return fail
execute unless loaded ~6 ~ ~-6 run return fail
fill ~-1 ~ ~-6 ~1 ~ ~-1 dark_prismarine replace stone
fill ~-2 ~ ~-5 ~2 ~ ~-2 dark_prismarine replace stone
fill ~-6 ~ ~-2 ~6 ~ ~ dark_prismarine replace stone
fill ~-5 ~ ~-3 ~-3 ~ ~1 dark_prismarine replace stone
fill ~3 ~ ~-3 ~5 ~ ~1 dark_prismarine replace stone
fill ~-4 ~ ~1 ~4 ~ ~4 dark_prismarine replace stone
fill ~-3 ~ ~5 ~-1 ~ ~5 dark_prismarine replace stone
fill ~1 ~ ~5 ~3 ~ ~5 dark_prismarine replace stone
fill ~-1 ~ ~-4 ~1 ~ ~-2 pink_concrete replace dark_prismarine
fill ~-5 ~ ~-1 ~5 ~ ~ pink_concrete replace dark_prismarine
fill ~-4 ~ ~-2 ~-3 ~ ~ pink_concrete replace dark_prismarine
fill ~3 ~ ~-2 ~4 ~ ~ pink_concrete replace dark_prismarine
fill ~-3 ~ ~2 ~-1 ~ ~4 pink_concrete replace dark_prismarine
fill ~1 ~ ~2 ~3 ~ ~4 pink_concrete replace dark_prismarine
fill ~-2 ~ ~1 ~2 ~ ~1 pink_concrete replace dark_prismarine
fill ~-1 ~ ~-1 ~1 ~ ~1 yellow_terracotta replace pink_concrete
fill ~ ~ ~-1 ~ ~ ~-1 ochre_froglight replace yellow_terracotta
fill ~-1 ~ ~ ~1 ~ ~ ochre_froglight replace yellow_terracotta
fill ~ ~ ~1 ~ ~ ~1 ochre_froglight replace yellow_terracotta
fill ~ ~ ~-5 ~ ~ ~-5 pearlescent_froglight replace dark_prismarine
fill ~-5 ~ ~-1 ~-5 ~ ~-1 pearlescent_froglight replace pink_concrete
fill ~5 ~ ~-1 ~5 ~ ~-1 pearlescent_froglight replace pink_concrete
fill ~-2 ~ ~4 ~-2 ~ ~4 pearlescent_froglight replace pink_concrete
fill ~2 ~ ~4 ~2 ~ ~4 pearlescent_froglight replace pink_concrete
execute if score stemp_arc int matches 20 run fill ~-5 ~ ~-5 ~5 ~ ~5 calcite replace pink_concrete
