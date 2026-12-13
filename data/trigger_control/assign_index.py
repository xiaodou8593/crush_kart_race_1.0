#!/usr/bin/env python3
"""
计算输入字符串的汉明重量（Hamming Weight，即二进制表示中 1 的个数）

用法:
    python hamming_weight.py                       # 交互式输入
    python hamming_weight.py "hello"               # 命令行参数
    python hamming_weight.py -e gbk "你好"         # 指定编码
    python hamming_weight.py -b 1011               # 把输入当作二进制数字串
    echo "abc" | python hamming_weight.py -v       # 管道输入 + 逐字节明细
"""

import argparse
import sys


def popcount(n: int) -> int:
    """计算非负整数 n 的汉明重量"""
    if hasattr(int, "bit_count"):      # Python 3.10+
        return n.bit_count()
    count = 0
    while n:
        n &= n - 1                     # 每次清除最低位的 1
        count += 1
    return count


def string_weight(s: str, encoding: str = "utf-8") -> int:
    """字符串按指定编码转成字节后，统计所有字节中 1 的总个数"""
    return sum(popcount(b) for b in s.encode(encoding))


def binary_string_weight(s: str) -> int:
    """把输入当作二进制数字串，例如 '1011' -> 3"""
    s = s.strip().replace(" ", "").replace("_", "")
    if s.lower().startswith("0b"):
        s = s[2:]
    if not s or any(c not in "01" for c in s):
        raise ValueError(f"不是合法的二进制串: {s!r}")
    return s.count("1")


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description="计算输入字符串的汉明重量")
    parser.add_argument("text", nargs="*", help="要计算的字符串；省略则从标准输入读取")
    parser.add_argument("-e", "--encoding", default="utf-8", help="字符编码，默认 utf-8")
    parser.add_argument("-b", "--as-binary", action="store_true",
                        help="把输入当作二进制数字串处理")
    parser.add_argument("-v", "--verbose", action="store_true", help="显示逐字节明细")
    args = parser.parse_args(argv)

    # 获取输入
    if args.text:
        s = " ".join(args.text)
    elif not sys.stdin.isatty():
        s = sys.stdin.read().rstrip("\n")
    else:
        s = input("请输入字符串: ")

    try:
        if args.as_binary:
            print(f"输入: {s!r}  (按二进制数字串)")
            print(f"汉明重量: {binary_string_weight(s)}")
        else:
            data = s.encode(args.encoding)
            print(f"输入: {s!r}  编码: {args.encoding}")
            print(f"字节数: {len(data)}")
            print(f"字节: {data.hex(' ')}")
            if args.verbose:
                for i, b in enumerate(data):
                    print(f"  [{i}] 0x{b:02x} = {b:08b} -> {popcount(b)}")
            print(f"汉明重量: {string_weight(s, args.encoding)}")
            print(f"分配编号: {string_weight(s, args.encoding)%10}")
            input("按任意键退出")
    except (UnicodeEncodeError, ValueError) as e:
        print(f"错误: {e}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())