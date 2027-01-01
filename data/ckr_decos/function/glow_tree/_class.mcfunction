#ckr_decos:glow_tree/_class
# 生成默认树模板，供赛道的 deco_plates 直接使用
# 输出 storage ckr_decos:class glow_tree_plate

function ckr_decos:glow_tree/_zero
function ckr_decos:glow_tree/_model
data modify storage ckr_decos:class glow_tree_plate set from storage ckr_decos:io result
data modify storage ckr_decos:class glow_tree_plate.module_prefix set value "ckr_decos:glow_tree/"
