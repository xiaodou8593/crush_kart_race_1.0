#ckr_mobs:l_creeper/set_explosion_event
# ckr_mobs:l_creeper/set_operation调用

function marker_control:data/_get
data modify storage marker_control:io result.del_func set value "ckr_mobs:l_creeper/explosion"
function marker_control:data/_store
tag @s add entity_todel

scoreboard players set @s killtime 2