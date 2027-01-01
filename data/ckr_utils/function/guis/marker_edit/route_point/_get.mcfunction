#ckr_utils:guis/marker_edit/route_point/_get
# 读取路线点 A 的编号和坐标，供连线和断线使用
# 以 A 为执行者，输出 <point_id,int> 和 start{<start_x,int,1w>,<start_y,int,1w>,<start_z,int,1w>}

scoreboard players operation point_id int = @s ckr_route_id
scoreboard players operation start_x int = @s x
scoreboard players operation start_y int = @s y
scoreboard players operation start_z int = @s z
