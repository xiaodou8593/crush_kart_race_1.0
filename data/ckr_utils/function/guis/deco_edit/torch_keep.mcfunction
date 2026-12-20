#ckr_utils:guis/deco_edit/torch_keep
# ckr_utils:guis/deco_edit/main调用

execute store result storage math:io xyz[0] double 0.0001 run scoreboard players get @s x
execute store result storage math:io xyz[1] double 0.0001 run scoreboard players get @s y
execute store result storage math:io xyz[2] double 0.0001 run scoreboard players get @s z
data modify entity @s Pos set from storage math:io xyz
scoreboard players set sres int 0
execute at @s if block ~ ~ ~ minecraft:wall_torch run scoreboard players set sres int 1
execute at @s if block ~ ~ ~ minecraft:torch run scoreboard players set sres int 1
# 区块安全
execute if score sres int matches 1 run return run tp @s 0 0 0

# 移除该火把
tellraw @a {"text":"[ckr_utils]: 移除一个火把","color":"gray"}
execute at @s run playsound minecraft:entity.arrow.hit_player player @a ~ ~ ~ 1 1
kill @s