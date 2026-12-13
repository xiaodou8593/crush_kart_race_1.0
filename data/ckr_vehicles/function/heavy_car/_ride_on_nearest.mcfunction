#ckr_vehicles:heavy_car/_ride_on_nearest
# 聊天栏快捷乘坐
# 输入执行位置
# 以乘坐者为执行者

tag @e[tag=input] remove input
tag @s add input
execute as @e[tag=ckr_vehicles_heavy_car,limit=1,sort=nearest] run function ckr_vehicles:heavy_car/_seat_on