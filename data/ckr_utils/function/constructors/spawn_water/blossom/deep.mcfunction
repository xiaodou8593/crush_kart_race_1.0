# @ 湖底高度，+Z 指向湖心。浅湖或小湖省略深入湖心的部分。
execute unless score a_min int matches 150000.. run return fail
execute unless score b_min int matches 150000.. run return fail
execute positioned ^ ^ ^8 if loaded ~ ~ ~ if block ~ ~ ~ stone if block ~ ~1 ~ water run function ckr_utils:constructors/spawn_water/blossom/reef
execute unless score a_min int matches 400000.. run return fail
execute unless score b_min int matches 400000.. run return fail

# 两条有间隔的入水提示：珍珠色岸灯对应粉花，青色岸灯对应白花。灯路与花纹均嵌在湖底。
execute if score stemp_arc int matches 3 run function ckr_utils:constructors/spawn_water/blossom/trail
execute if score stemp_arc int matches 20 run function ckr_utils:constructors/spawn_water/blossom/trail
execute if score stemp_arc int matches 10..14 positioned ^ ^ ^19 if loaded ~ ~ ~ if block ~ ~ ~ stone if block ~ ~1 ~ water run function ckr_utils:constructors/spawn_water/blossom/reef
