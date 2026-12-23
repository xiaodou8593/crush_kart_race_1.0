#ckr_mobs:l_creeper/_new
# 使用数据模板生成实体对象
# 输入数据模板storage ckr_mobs:io input
# 输入执行位置
# 输出 @e[tag=result,limit=1]

tag @e[tag=result] remove result
summon creeper ~ ~ ~ {Tags:["ckr_mobs_l_creeper", "result"],ExplosionRadius:1,Fuse:12,powered:1b,Passengers:[{id:"minecraft:marker",Tags:["ckr_creeper_explosion"],CustomName:"ckr_creeper_explosion"}]}
execute as @e[tag=result,limit=1] run function ckr_mobs:l_creeper/set
execute as @e[tag=result,limit=1] run function ckr_mobs:l_creeper/set_operation