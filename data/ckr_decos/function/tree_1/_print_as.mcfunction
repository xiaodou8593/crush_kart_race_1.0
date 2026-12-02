#ckr_decos:tree_1/_print_as
# 打印实例数据

tellraw @a ["ckr_decos:tree_1 as: ", "{"]
tellraw @a ["    ", "coord: ", "[", {"score":{"name":"@s", "objective":"x"}}, ", " ,{"score":{"name":"@s", "objective":"y"}}, ", " ,{"score":{"name":"@s", "objective":"z"}}, "]"]
tellraw @a "}"