#ckr_mobs:l_creeper/_class
# 生成预设静态数据模板

function ckr_mobs:l_creeper/_zero
scoreboard players set hp int 20
data modify storage ckr_mobs:io entity_type set value "minecraft:creeper"
scoreboard players set coins_min int 15
scoreboard players set coins_max int 25
function ckr_mobs:l_creeper/_model
data modify storage ckr_mobs:class l_creeper_plate set from storage ckr_mobs:io result
data modify storage ckr_mobs:class l_creeper_plate.module_prefix set value "ckr_mobs:l_creeper/"