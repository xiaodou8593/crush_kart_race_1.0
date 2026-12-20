#ckr_utils:guis/deco_edit/place_torch
# ckr_utils:guis/deco_edit/main调用

tp @s ~ ~ ~
data modify storage math:io xyz set from entity @s Pos
execute store result score x int run data get storage math:io xyz[0] 10000
execute store result score y int run data get storage math:io xyz[1] 10000
execute store result score z int run data get storage math:io xyz[2] 10000
execute positioned 0.0 0.0 0.0 run tp @s ^ ^ ^8.0
data modify storage math:io xyz set from entity @s Pos
execute store result score line_dx int run data get storage math:io xyz[0] 10000
execute store result score line_dy int run data get storage math:io xyz[1] 10000
execute store result score line_dz int run data get storage math:io xyz[2] 10000

scoreboard players set res int 0
data modify storage math:io render_command set value "function ckr_utils:guis/deco_edit/detect_torch"
function math:line/_render_by_block

# 区块安全
tp @s 0 0 0

scoreboard players reset @a[tag=tmp,limit=1] ckr_place_torch