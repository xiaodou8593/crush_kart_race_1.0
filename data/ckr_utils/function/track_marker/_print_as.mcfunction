#ckr_utils:track_marker/_print_as
# 在聊天栏显示标记保存的端点、半径、段长和里程，1 格记作 10000
# 执行者为 track_marker 实例

tellraw @a ["_entity: ", "{"]
tellraw @a ["    ", "start: ", "[", {"score":{"name":"@s", "objective":"start_x"}}, ", ", {"score":{"name":"@s", "objective":"start_y"}}, ", ", {"score":{"name":"@s", "objective":"start_z"}}, "]", ","]
tellraw @a ["    ", "end: ", "[", {"score":{"name":"@s", "objective":"end_x"}}, ", ", {"score":{"name":"@s", "objective":"end_y"}}, ", ", {"score":{"name":"@s", "objective":"end_z"}}, "]", ","]
tellraw @a ["    ", "radius: ", {"score":{"name":"@s", "objective":"radius"}}, ","]
tellraw @a ["    ", "prefix_dist: ", {"score":{"name":"@s", "objective":"prefix_dist"}}, ","]
tellraw @a ["    ", "suffix_dist: ", {"score":{"name":"@s", "objective":"suffix_dist"}}, ","]
tellraw @a ["    ", "seg_len: ", {"score":{"name":"@s", "objective":"seg_len"}}, ","]
tellraw @a ["    ", "half_len: ", {"score":{"name":"@s", "objective":"half_len"}}, ","]
tellraw @a ["    ", "pre_dist: ", {"score":{"name":"@s", "objective":"pre_dist"}}, ","]
tellraw @a ["    ", "total_dist: ", {"score":{"name":"@s", "objective":"total_dist"}}]
tellraw @a "}"
