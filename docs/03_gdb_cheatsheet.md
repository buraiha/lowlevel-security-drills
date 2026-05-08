# 03. GDBチートシート

## 起動

```bash
gdb ./build/day03_strcpy
```

## 基本操作

```gdb
break main
run AAAA
next
step
continue
quit
```

## 変数を見る

```gdb
print buf
print &buf
print argc
print argv[1]
```

## レジスタを見る

```gdb
info registers
info registers rip rsp rbp
```

## スタックを見る

```gdb
x/32xb &buf
x/64gx $rsp
x/32i $rip
```

意味:

- `x`: examine memory
- `/32x`: 32個、16進数表示
- `b`: byte
- `g`: giant word、8バイト
- `i`: instruction

## 関数を見る

```gdb
disassemble main
disassemble func
info frame
bt
```

## 長い入力で実行

```gdb
run $(python3 -c 'print("A"*64)')
```

シェル展開がGDB内で期待通り動かない場合は、外側のシェルから渡してください。

```bash
gdb --args ./build/day03_strcpy $(python3 -c 'print("A"*64)')
```

GDB内:

```gdb
run
```
