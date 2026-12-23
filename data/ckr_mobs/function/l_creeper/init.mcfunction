#ckr_mobs:l_creeper/init
# 初始化l_creeper模块

data modify storage ckr_mobs:io entity_type set value ""
data modify storage ckr_mobs:io last_attacker set value ""

scoreboard objectives add hp dummy
scoreboard objectives add damage dummy
scoreboard objectives add coins_min dummy
scoreboard objectives add coins_max dummy

function ckr_mobs:l_creeper/_consts

function ckr_mobs:l_creeper/_class

function ckr_mobs:l_creeper/init_operation