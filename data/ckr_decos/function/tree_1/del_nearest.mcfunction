#ckr_decos:tree_1/del_nearest
# ckr_decos:tree_1/_del_nearest调用
# ckr_decos:tunnel/_del_nearest调用

scoreboard players operation vec_x int = @s x
scoreboard players operation vec_y int = @s y
scoreboard players operation vec_z int = @s z
scoreboard players operation vec_x int -= x int
scoreboard players operation vec_y int -= y int
scoreboard players operation vec_z int -= z int
execute store result score temp_len int run compute default float math:vec/_norm_len
execute if score temp_len int < res int run tag @e[tag=result,limit=1] remove result
execute if score temp_len int < res int run tag @s add result
scoreboard players operation res int < temp_len int