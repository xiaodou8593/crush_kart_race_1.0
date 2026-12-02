#ckr_decos:tree_1/_print
# 打印临时对象数据

tellraw @a ["ckr_decos:tree_1: ", "{"]
tellraw @a ["    ", "coord: ", "[", {"score":{"name":"x", "objective":"int"}}, ", " ,{"score":{"name":"y", "objective":"int"}}, ", " ,{"score":{"name":"z", "objective":"int"}}, "]"]
tellraw @a "}"