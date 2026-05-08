# Day 3: strcpyの危険性

## 目的

- C文字列が `\0` 終端であることを理解する
- `strcpy` がコピー先サイズを知らないことを理解する
- 長すぎる入力でメモリが壊れることを観察する

## 実行

```bash
make run-day03-short
make run-day03-long
```

## GDBで見る

```bash
gdb --args ./build/day03_strcpy $(python3 -c 'print("A"*64)')
```

GDB内:

```gdb
break main
run
next
next
print &buf
x/32xb &buf
info registers
```

## 観察ポイント

- `buf` は8バイトしかない
- 入力が8バイトを超えると、隣接するメモリへ書き込む可能性がある
- すぐ落ちる場合も、落ちない場合もある
- 「落ちないから安全」ではない
