#ckr_utils:guis/deco_edit/detect_torch
# ckr_utils:guis/deco_edit/place_torch调用

execute if score res int matches 1 run return fail
scoreboard players set sres int 0
execute if block ~ ~ ~ minecraft:wall_torch run scoreboard players set sres int 1
execute if block ~ ~ ~ minecraft:torch run scoreboard players set sres int 1
execute if score sres int matches 0 run return fail

# 读入一个火把
scoreboard players set res int 1
tellraw @a {"text":"[ckr_utils]: 读入一个火把","color":"gray"}
playsound minecraft:entity.arrow.hit_player player @a ~ ~ ~ 1 1

function math:line/_push
tp @s ~ ~ ~
data modify storage math:io xyz set from entity @s Pos
execute store result score x int run data get storage math:io xyz[0] 10000
execute store result score y int run data get storage math:io xyz[1] 10000
execute store result score z int run data get storage math:io xyz[2] 10000
execute if block ~ ~ ~ minecraft:torch run scoreboard players set rotation int -1
execute if block ~ ~ ~ minecraft:wall_torch[facing="south"] run scoreboard players set rotation int 0
execute if block ~ ~ ~ minecraft:wall_torch[facing="west"] run scoreboard players set rotation int 1
execute if block ~ ~ ~ minecraft:wall_torch[facing="north"] run scoreboard players set rotation int 2
execute if block ~ ~ ~ minecraft:wall_torch[facing="east"] run scoreboard players set rotation int 3
function ckr_decos:torch/_model
data modify storage ckr_decos:io input set from storage ckr_decos:io result
function ckr_decos:torch/_new
function math:line/_pop

# 计数器+1
execute as @a[tag=tmp,limit=1] run function iframe:player_space/_get
execute store result score temp_cnt int run data get storage iframe:io player.deco_cnt
execute store result score @e[tag=result,limit=1] int store result storage iframe:io player.deco_cnt int 1 run scoreboard players add temp_cnt int 1
execute as @a[tag=tmp,limit=1] run function iframe:player_space/_store