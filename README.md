# Low-Level Security Drills

低レイヤセキュリティを「攻撃手順の暗記」ではなく、C言語・Linuxプロセス・メモリ破壊・防御機構の理解として学ぶためのドリル集です。

## 目的

このリポジトリの目的は次の通りです。

- Cのメモリ破壊が何か説明できるようになる
- GDBでクラッシュ原因を追えるようになる
- スタックフレーム、レジスタ、ELFの基礎を理解する
- ASLR、NX、stack canary などの防御機構の意味を理解する
- 危険な実装を安全な実装に置き換えられるようになる

## 注意

この教材は、必ず自分のローカルVM、コンテナ、または許可された学習環境だけで使ってください。
実在サービス、第三者のシステム、許可のない環境に対して使ってはいけません。

## 推奨環境

Ubuntu / Debian 系のLinux環境を想定しています。

```bash
sudo apt update
sudo apt install -y build-essential gdb binutils strace ltrace file python3 util-linux
```

## ディレクトリ構成

```text
lowlevel-security-drills/
├── README.md
├── Makefile
├── docs/
│   ├── 00_policy.md
│   ├── 01_environment.md
│   ├── 02_learning_path.md
│   ├── 03_gdb_cheatsheet.md
│   ├── 04_defenses.md
│   └── 05_glossary.md
├── src/
│   ├── day01_stack/
│   ├── day02_pointer_array/
│   ├── day03_strcpy/
│   ├── day05_frame/
│   ├── day06_overwrite_var/
│   └── day13_safe_copy/
├── notes/
│   └── observation_template.md
└── scripts/
    └── checksec_basic.sh
```

## 使い方

すべてビルドする場合:

```bash
make all
```

個別に実行する場合:

```bash
make run-day01
make run-day02
make run-day03-short
make run-day03-long
make run-day05
make run-day06-short
make run-day06-long
make run-day13-long
```/Users/takashi/Downloads/lowlevel-security-drills/Makefile

生成物を削除する場合:

```bash
make clean
```

## 学習順

まずは以下の順番で進めてください。

1. `docs/00_policy.md`
2. `docs/01_environment.md`
3. `docs/02_learning_path.md`
4. `src/day01_stack/README.md`
5. `src/day02_pointer_array/README.md`
6. `src/day03_strcpy/README.md`
7. `docs/03_gdb_cheatsheet.md`
8. `src/day05_frame/README.md`
9. `src/day06_overwrite_var/README.md`
10. `docs/04_defenses.md`
11. `src/day13_safe_copy/README.md`

