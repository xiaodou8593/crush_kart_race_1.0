#ckr_decos:glow_tree/_new
# 从数据模板创建树实例
# 输入 storage ckr_decos:io input
# 输出 @e[tag=result,limit=1]

tag @e[tag=result] remove result
execute positioned 0.0 0.0 0.0 summon minecraft:marker run function ckr_decos:glow_tree/new
