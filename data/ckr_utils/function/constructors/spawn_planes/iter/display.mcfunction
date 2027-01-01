#ckr_utils:constructors/spawn_planes/iter/display
# ckr_utils:constructors/spawn_planes/_iter调用

tag @s add vp_instance
tag @s add ckr_road_display
execute if score stemp_track_1 int matches 1 run return run function ckr_decos:track_1/_apply_plane
item replace entity @s container.0 with minecraft:glass
