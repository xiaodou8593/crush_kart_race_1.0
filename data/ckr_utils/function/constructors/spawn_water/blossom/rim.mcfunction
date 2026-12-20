# 保留近岸水面和出入水缓冲带。探测真实沙地，外圈越宽，可用的落点越多。
execute if score stemp_width int matches 150000.. if score stemp_arc int matches 0..14 positioned ^ ^ ^-9 \
    if loaded ~ ~ ~ if block ~ ~ ~ sand run function ckr_utils:constructors/spawn_water/blossom/meadow
execute if score stemp_width int matches 110000.. if score stemp_arc int matches 19..23 positioned ^ ^ ^-7 \
    if loaded ~ ~ ~ if block ~ ~ ~ sand run function ckr_utils:constructors/spawn_water/blossom/rock
execute if score stemp_width int matches 250000.. unless score stemp_arc int matches 15..18 positioned ^ ^ ^-19 \
    if loaded ~ ~ ~ if block ~ ~ ~ sand run function ckr_utils:constructors/spawn_water/blossom/meadow
execute if score stemp_width int matches 350000.. if score stemp_arc int matches 3..21 positioned ^ ^ ^-29 \
    if loaded ~ ~ ~ if block ~ ~ ~ sand run function ckr_utils:constructors/spawn_water/blossom/meadow
execute if score stemp_width int matches 460000.. unless score stemp_arc int matches 9..13 positioned ^ ^ ^-40 \
    if loaded ~ ~ ~ if block ~ ~ ~ sand run function ckr_utils:constructors/spawn_water/blossom/meadow
execute if score stemp_width int matches 570000.. if score stemp_arc int matches 1..15 positioned ^ ^ ^-51 \
    if loaded ~ ~ ~ if block ~ ~ ~ sand run function ckr_utils:constructors/spawn_water/blossom/meadow

# 岸壁的灯带与深处的花心共用径线；即使很窄的滩也保留潜水提示。
execute if score temp_depth int matches 12.. if block ~ ~ ~ stone run function ckr_utils:constructors/spawn_water/blossom/wall
