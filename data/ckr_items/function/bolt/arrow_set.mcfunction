#ckr_items:bolt/arrow_set
# ckr_items:bolt/main调用

execute on origin unless entity @s[tag=tmp] run return fail

# 设置箭矢骑乘者
data modify storage vp_core:io input set value {del_func:"ckr_items:bolt/explode"}
function vp_core:utils/arrow_rider/_new
execute as @a[tag=tmp,limit=1] on vehicle on vehicle run data modify entity @e[tag=result,limit=1] data.master_uuid set from entity @s UUID

# 设置清理时间
scoreboard players set @s killtime 120

tag @s add ckr_bolt_arrow