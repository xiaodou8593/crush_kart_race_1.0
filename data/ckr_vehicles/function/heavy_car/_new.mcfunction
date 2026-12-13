#ckr_vehicles:heavy_car/_new
# 使用数据模板生成实体对象
# 输入数据模板storage ckr_vehicles:io input
# 输入执行位置
# 输出 @e[tag=result,limit=1]

tag @e[tag=result] remove result
summon item_display ~ ~ ~ {Tags:["ckr_vehicles_heavy_car","result"],CustomName:"ckr_vehicles_heavy_car",item_display:"fixed",teleport_duration:1,interpolation_duration:1,brightness:{sky:15,block:15},Passengers:[{id:"minecraft:interaction",Tags:["ckr_vehicles_heavy_car_interaction"]}]}
execute as @e[tag=result,limit=1] run function ckr_vehicles:heavy_car/set
execute as @e[tag=result,limit=1] run function ckr_vehicles:heavy_car/set_operation