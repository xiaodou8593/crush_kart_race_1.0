# 贴墙的短台由上向下收窄，避免横贯湖心。只替换原有水，台面不使用重力方块。
fill ~-1 ~-9 ~-1 ~1 ~-8 ~1 tuff replace water
fill ~-2 ~-7 ~-2 ~2 ~-6 ~2 mossy_cobblestone replace water
execute if score stemp_arc int matches 0..8 run fill ~-2 ~-5 ~-2 ~2 ~-5 ~2 sandstone replace water
execute if score stemp_arc int matches 19..22 run fill ~-2 ~-5 ~-2 ~2 ~-5 ~2 prismarine replace water
execute positioned ^ ^-4 ^1.5 if block ~ ~ ~ water if block ~ ~-1 ~ sandstone run setblock ~ ~ ~ seagrass
execute positioned ^ ^-4 ^1.5 if block ~ ~ ~ water if block ~ ~-1 ~ prismarine run setblock ~ ~ ~ sea_pickle[pickles=3,waterlogged=true]
