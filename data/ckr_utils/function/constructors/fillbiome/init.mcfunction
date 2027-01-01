#ckr_utils:constructors/fillbiome/init
# ckr_utils:_init、ckr_utils:constructors/spawn_decos/set/biome调用

data modify storage module_control:io input set value {prefix:"ckr_utils:constructors/fillbiome/",namespace:"ckr_utils"}
function module_control:data/_reg
scoreboard players operation #ckr_utils:constructors/fillbiome/ module_id = res int
function ckr_utils:constructors/fillbiome/_class
