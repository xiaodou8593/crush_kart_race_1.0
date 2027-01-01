#ckr_utils:guis/marker_edit/build/prepare
# ckr_utils:guis/marker_edit/_build调用
# seg_len 用 10000 表示 1 格。段长必须大于 0 且不超过 48 格

scoreboard players operation start_x int = @s start_x
scoreboard players operation start_y int = @s start_y
scoreboard players operation start_z int = @s start_z
scoreboard players operation end_x int = @s end_x
scoreboard players operation end_y int = @s end_y
scoreboard players operation end_z int = @s end_z
execute store result score @s seg_len run compute default float ckr_utils:track_marker/_seg_len
execute unless score @s seg_len matches 1..480000 run scoreboard players set temp_invalid int 1
