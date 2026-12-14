#ckr_utils:water_area/_new
# 使用数据模板生成实体对象
# 输入数据模板storage ckr_utils:io input
# 输入执行位置
# 输出 @e[tag=result,limit=1]

tag @e[tag=result] remove result
summon marker ~ ~ ~ {Tags:["ckr_utils_water_area", "result"],CustomName:"ckr_utils_water_area"}
execute as @e[tag=result,limit=1] run function ckr_utils:water_area/set
execute as @e[tag=result,limit=1] run function ckr_utils:water_area/set_operation