#ckr_utils:constructors/spawn_slopes/spawn/display
# ckr_utils:constructors/spawn_slopes/spawn调用

tag @s add vp_instance
tag @s add ckr_road_display
execute if score stemp_track_1 int matches 1 run return run function ckr_decos:track_1/_apply_slope
item replace entity @s container.0 with minecraft:glass
