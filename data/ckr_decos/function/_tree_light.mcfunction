#ckr_decos:_tree_light
# 灯光装饰一棵树
# 输入光源方块storage ckr_decos:io input
# 输出entity @e[tag=result]
# 传入执行位置
# 传入世界实体为执行者

tag @e[tag=result] remove result
data modify storage ckr_decos:io temp set value {}

function ckr_decos:tree_light_dfs

# 坐标安全
tp @s 0 0 0