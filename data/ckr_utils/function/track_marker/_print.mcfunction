#ckr_utils:track_marker/_print
# 在聊天栏显示当前记分板里的线段数据，1 格记作 10000

tellraw @a ["_this: ", "{"]
tellraw @a ["    ", "start: ", "[", {"score":{"name":"start_x", "objective":"int"}}, ", ", {"score":{"name":"start_y", "objective":"int"}}, ", ", {"score":{"name":"start_z", "objective":"int"}}, "]", ","]
tellraw @a ["    ", "end: ", "[", {"score":{"name":"end_x", "objective":"int"}}, ", ", {"score":{"name":"end_y", "objective":"int"}}, ", ", {"score":{"name":"end_z", "objective":"int"}}, "]", ","]
tellraw @a ["    ", "radius: ", {"score":{"name":"radius", "objective":"int"}}, ","]
tellraw @a ["    ", "prefix_dist: ", {"score":{"name":"prefix_dist", "objective":"int"}}, ","]
tellraw @a ["    ", "suffix_dist: ", {"score":{"name":"suffix_dist", "objective":"int"}}]
tellraw @a "}"
