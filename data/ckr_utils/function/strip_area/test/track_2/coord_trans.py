#!/usr/bin/env python3
"""
将 Minecraft 整数方块坐标转换为浮点坐标（方块中心）。

输入格式：多行 "x y z"，以井号 '#' 结尾（可单独一行 #，也可在某行末尾加 #）。
输出格式：每行 "[x.5d,y.0d,z.5d]"

转换规则：X+0.5, Y 不变, Z+0.5
示例：0 0 0  ->  [0.5d,0.0d,0.5d]
"""

import sys


def convert(line: str):
    """将一行 'x y z' 转换为 '[x+0.5d, y.0d, z+0.5d]'，失败返回 None。"""
    parts = line.strip().split()
    if len(parts) < 3:
        return None
    try:
        x, y, z = int(parts[0]), int(parts[1]), int(parts[2])
    except ValueError:
        return None
    # X、Z 取方块中心 (+0.5)，Y 保持原整数（转为带 .0 的浮点表示）
    return f"[{x + 0.5}d,{float(y)}d,{z + 0.5}d]"


def read_inputs(stream):
    """从输入流读取所有坐标行，遇到 '#' 即停止。"""
    lines = []
    for line in stream:
        s = line.strip()
        if not s:
            continue
        if s == "#":
            break
        if s.endswith("#"):
            s = s[:-1].strip()
            if s:
                lines.append(s)
            break
        lines.append(s)
    return lines


def main():
    # 支持两种用法：
    #   1) python script.py < coords.txt   (从文件/管道读取)
    #   2) python script.py                 (手动输入，回车输入多行，最后输入 #)
    lines = read_inputs(sys.stdin)
    for line in lines:
        result = convert(line)
        if result:
            print(result)
    input("按任意键结束")


if __name__ == "__main__":
    main()