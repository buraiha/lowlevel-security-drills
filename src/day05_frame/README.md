# Day 5: 関数呼び出しとスタックフレーム

## 目的

- 関数呼び出し時のスタックフレームを見る
- `call` と `ret` を観察する
- `rbp` と `rsp` の役割を確認する

## 実行

```bash
make run-day05
```

## GDB

```bash
gdb ./build/day05_frame
```

GDB内:

```gdb
break func
run
info frame
info registers rbp rsp rip
disassemble func
x/32gx $rsp
```

## 観察ポイント

- `func` に入った時点でスタックがどうなっているか
- `local` がどこに置かれているか
- `ret` でどこへ戻るか
