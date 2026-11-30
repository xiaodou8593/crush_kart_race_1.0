#ckr_decos:tree_1/_new
# 使用数据模板生成实体对象
# 输入数据模板storage ckr_decos:io input
# 输出 @e[tag=result,limit=1]

tag @e[tag=result] remove result
summon marker 0 0 0 {Tags:["ckr_decos_tree_1", "result"],CustomName:"ckr_decos_tree_1"}
execute as @e[tag=result,limit=1] run function ckr_decos:tree_1/set
execute as @e[tag=result,limit=1] run function ckr_decos:tree_1/set_operation