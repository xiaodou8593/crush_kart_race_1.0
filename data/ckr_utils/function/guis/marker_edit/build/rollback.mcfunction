#ckr_utils:guis/marker_edit/build/rollback
# ckr_utils:guis/marker_edit/_build调用
# 有一段没建好，删掉这次生成的标记，留下潜影贝和连线供玩家修改

execute as @e[tag=ckr_utils_track_marker,tag=!vp_instance] run function ckr_utils:track_marker/_del
tellraw @s "构建失败，编辑点已保留"
return fail
