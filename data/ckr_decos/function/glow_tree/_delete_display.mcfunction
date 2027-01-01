#ckr_decos:glow_tree/_delete_display
# 用同一树型的空白结构清理树占用的方块
# 传入树实例为执行者，清理后将执行者送回原点

function ckr_decos:glow_tree/to_root
execute at @s run function ckr_decos:glow_tree/erase
tp @s 0 0 0
