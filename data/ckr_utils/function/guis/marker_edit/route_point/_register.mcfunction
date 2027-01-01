#ckr_utils:guis/marker_edit/route_point/_register
# 分配路线点编号，保存放置时的坐标，避免潜影贝吸附方块后改变路线
# 以新潜影贝为执行者，输入 coord{<x,int,1w>,<y,int,1w>,<z,int,1w>}

tag @s remove ckr_route_new
tag @s add ckr_route_point
scoreboard players operation @s x = x int
scoreboard players operation @s y = y int
scoreboard players operation @s z = z int
execute store result score @s ckr_route_id run scoreboard players add #id ckr_route_id 1
execute if score #points ckr_route_id matches 0.. run scoreboard players add #points ckr_route_id 1
data merge entity @s {CustomName:{text:"路线点",color:"aqua"},CustomNameVisible:1b,NoAI:1b,Silent:1b,NoGravity:1b,PersistenceRequired:1b,Color:3b,DeathLootTable:"minecraft:empty"}
execute at @s run function ckr_utils:guis/marker_edit/_pin
