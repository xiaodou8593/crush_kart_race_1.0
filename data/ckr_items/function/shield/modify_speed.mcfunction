#ckr_items:shield/modify_speed
# ckr_items:shield/_trigger调用

execute store result score stemp_k int run compute default float ckr_items:boost/_modify_rate -10000
scoreboard players add stemp_k int 10000
scoreboard players operation stemp_k int > 0 int
scoreboard players operation stemp_k int *= ckr_items_shield_k int
scoreboard players operation stemp_k int /= 10000 int

scoreboard players operation stemp_x int = @s kvec_x
scoreboard players operation stemp_y int = @s kvec_y
scoreboard players operation stemp_z int = @s kvec_z
scoreboard players operation stemp_x int *= stemp_k int
scoreboard players operation stemp_y int *= stemp_k int
scoreboard players operation stemp_z int *= stemp_k int
scoreboard players operation stemp_x int /= 10000 int
scoreboard players operation stemp_y int /= 10000 int
scoreboard players operation stemp_z int /= 10000 int
scoreboard players operation @s vx += stemp_x int
scoreboard players operation @s vy += stemp_y int
scoreboard players operation @s vz += stemp_z int