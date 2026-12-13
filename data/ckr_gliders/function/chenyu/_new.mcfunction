#ckr_gliders:chenyu/_new
# 使用数据模板生成实体对象
# 输入数据模板storage ckr_gliders:io input
# 输入执行位置
# 输出 @e[tag=result,limit=1]

tag @e[tag=result] remove result
summon item_display ~ ~ ~ {Tags:["ckr_gliders_chenyu", "result"],item_display:"fixed",CustomName:"ckr_gliders_chenyu",interpolation_duration:1,brightness:{sky:15,block:15}}
execute as @e[tag=result,limit=1] run function ckr_gliders:chenyu/set
execute as @e[tag=result,limit=1] run function ckr_gliders:chenyu/set_operation