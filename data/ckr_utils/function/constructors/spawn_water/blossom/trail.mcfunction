# 三颗灯从岸边指向花心。中心上方保持纯水，可留给赛道自身的宝藏系统。
execute positioned ^ ^ ^13 if block ~ ~ ~ stone if block ~ ~1 ~ water run setblock ~ ~ ~ sea_lantern
execute positioned ^ ^ ^18 if block ~ ~ ~ stone if block ~ ~1 ~ water run setblock ~ ~ ~ sea_lantern
execute positioned ^ ^ ^23 if block ~ ~ ~ stone if block ~ ~1 ~ water run setblock ~ ~ ~ pearlescent_froglight
execute positioned ^ ^ ^32 if loaded ~ ~ ~ if block ~ ~ ~ stone if block ~ ~1 ~ water run function ckr_utils:constructors/spawn_water/blossom/flower
