import nbtlib


def extract_track_data(command: str):
    # 提取 setblock 命令中的方块实体 NBT
    start = command.find("{")
    end = command.rfind("}")

    if start == -1 or end <= start:
        raise ValueError("命令中未找到有效的 NBT 数据")

    snbt = command[start:end + 1]

    # 解析 SNBT
    chest = nbtlib.parse_nbt(snbt)

    # 查找 Slot:0b 的物品
    for item in chest.get("Items", []):
        if item.get("Slot") == 0:
            return item["components"]["minecraft:custom_data"]["track_data"]

    raise ValueError("未找到 Slot:0b 的物品")


if __name__ == "__main__":
    command = input("请输入 setblock 命令：\n")

    try:
        track_data = extract_track_data(command)

        # 输出 SNBT 格式的赛道数据
        print("\n\n------------------------\n\n")
        print(track_data.snbt())
        input("按任意键结束")

    except (ValueError, KeyError, TypeError) as e:
        print(f"提取失败：{e}")