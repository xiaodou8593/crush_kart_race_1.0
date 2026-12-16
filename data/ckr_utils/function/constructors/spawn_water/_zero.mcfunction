#ckr_utils:constructors/spawn_water/_zero
# 把临时对象的全部数据置0

data modify storage ckr_utils:io water_area_plate set value {}
data modify storage math:io points set value []
data modify storage vp_core:io constructor_state set value 0b
scoreboard players set vp_progress int 0