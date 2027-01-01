#ckr_utils:guis/track_edit/exit
# ckr_utils:guis/track_edit/main调用

# 旧版可以带着草稿回到主界面。先构建，成功后留在主界面供玩家保存
execute if entity @e[tag=ckr_route_point,limit=1] run return run function ckr_utils:guis/track_edit/exit/build

gamerule max_command_forks 2147483647

# 清理所有地形建模实体
function ckr_utils:guis/marker_edit/_clear
kill @e[tag=ckr_slope,tag=!vp_instance]
kill @e[tag=ckr_plane,tag=!vp_instance]
kill @e[tag=ckr_slope_display,tag=!vp_instance]
kill @e[tag=ckr_plane_display,tag=!vp_instance]
kill @e[tag=ckr_slope_point]
kill @e[tag=ckr_plane_point]
kill @e[tag=ckr_wall_point]
kill @e[tag=ckr_pool_point]
execute as @e[tag=ckr_utils_wall_area,tag=!vp_instance] run function ckr_utils:wall_area/_delete_display_as
execute as @e[tag=ckr_utils_wall_area,tag=!vp_instance] run function ckr_utils:wall_area/_del
execute as @e[tag=ckr_utils_pool_area,tag=!vp_instance] run function ckr_utils:pool_area/_delete_display_as
execute as @e[tag=ckr_utils_pool_area,tag=!vp_instance] run function ckr_utils:pool_area/_del
execute as @e[tag=ckr_utils_strip_area,tag=!vp_instance] run function ckr_utils:strip_area/_del
execute as @e[tag=ckr_utils_strip_area_display,tag=!vp_instance] run function math:visual_plane/_del
execute as @e[tag=spawn_vehicles] run function ckr_utils:constructors/spawn_vehicles/_del
execute as @e[tag=ckr_deco,tag=!vp_instance] run function module_control:_call_method {path:"_delete_display_as"}
execute as @e[tag=ckr_deco,tag=!vp_instance] run function module_control:_call_method {path:"_del"}

kill @e[tag=ckr_del_point]

function iframe:_exit_inv
