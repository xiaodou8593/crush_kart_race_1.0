#ckr_utils:strip_area/funcs/finish_line
# ckr_utils:strip_area/funcs/*调用

# 如果没有圈数限制则提前返回
execute if score ckr_no_limit int matches 1 run return fail

# 选中玩家
scoreboard players operation tempid int = @s vve_id
execute as @a[tag=vp_gamer] if score @s ckr_vehicle_slot = tempid int run tag @s add tmp

# 判断胜利/超时
execute if score game_timer int <= ckr_max_time int as @a[tag=tmp,limit=1] run function ckr_player:winning/_enter
execute if score game_timer int > ckr_max_time int as @a[tag=tmp,limit=1] run function ckr_player:tle/_enter

tag @a[tag=tmp] remove tmp