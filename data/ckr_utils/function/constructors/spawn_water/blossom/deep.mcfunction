#ckr_utils:constructors/spawn_water/blossom/deep
# ckr_utils:constructors/spawn_water/blossom/anchor调用

# 内边界两轴至少15格才生成浅礁
execute unless score a_min int matches 150000.. run return fail
execute unless score b_min int matches 150000.. run return fail
execute positioned ^ ^ ^8 \
	if loaded ~ ~ ~ \
	if block ~ ~ ~ minecraft:stone \
	if block ~ ~1 ~ minecraft:water \
	run function ckr_utils:constructors/spawn_water/blossom/reef

# 内边界两轴至少40格才生成灯路与花心
execute unless score a_min int matches 400000.. run return fail
execute unless score b_min int matches 400000.. run return fail

# 两条有间隔的入水灯路
execute if score stemp_arc int matches 3 run function ckr_utils:constructors/spawn_water/blossom/trail
execute if score stemp_arc int matches 20 run function ckr_utils:constructors/spawn_water/blossom/trail
execute if score stemp_arc int matches 10..14 positioned ^ ^ ^19 \
	if loaded ~ ~ ~ \
	if block ~ ~ ~ minecraft:stone \
	if block ~ ~1 ~ minecraft:water \
	run function ckr_utils:constructors/spawn_water/blossom/reef