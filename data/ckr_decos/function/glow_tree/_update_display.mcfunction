#ckr_decos:glow_tree/_update_display
# 按临时对象的树型和朝向放置方块
# 传入位于原点的树实例或装饰构造器，放置后将执行者送回原点

function ckr_decos:glow_tree/to_root
execute at @s run function ckr_decos:glow_tree/place
tp @s 0 0 0
