# 04. 防御機構

## ASLR

Address Space Layout Randomization の略です。

プロセス内のスタック、ヒープ、ライブラリなどのアドレスを毎回変化させます。

確認:

```bash
cat /proc/sys/kernel/randomize_va_space
```

同じプログラムを複数回実行して、アドレスが変わるか確認します。

```bash
./build/day01_stack
./build/day01_stack
./build/day01_stack
```

## Stack Canary

関数の戻りアドレスなど重要な情報の手前に検査用の値を置き、関数復帰時に破壊されていないか確認する仕組みです。

ビルド例:

```bash
gcc -g -O0 -fstack-protector-strong src/day03_strcpy/day03_strcpy.c -o build/day03_with_canary
```

## NX bit / non-executable stack

スタックやヒープなど、データ領域を命令として実行できないようにする仕組みです。

確認:

```bash
readelf -W -l ./build/day03_strcpy | grep GNU_STACK
```

`RWE` ではなく `RW` であれば、通常は実行不可スタックです。

## PIE

Position Independent Executable の略です。

実行ファイル本体もランダムなアドレスに配置しやすくします。

確認:

```bash
file ./build/day03_strcpy
```

## RELRO

Global Offset Table などの一部領域を読み取り専用にして、実行時の書き換えを難しくする仕組みです。

このドリルでは詳細には踏み込みませんが、`checksec` 相当の観点として名前を覚えておくとよいです。
