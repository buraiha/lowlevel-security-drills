# 01. 環境準備

## 推奨環境

Ubuntu / Debian 系Linuxを推奨します。

ローカルVM、WSL、Podman/Dockerコンテナなど、自分で壊してよい環境を使ってください。

## パッケージインストール

```bash
sudo apt update
sudo apt install -y build-essential gdb binutils strace ltrace file python3 util-linux
```

## 確認

```bash
gcc --version
gdb --version
objdump --version
readelf --version
strace --version
file --version
```

## ビルド

```bash
make all
```

## ASLR確認

```bash
cat /proc/sys/kernel/randomize_va_space
```

値の意味:

- `0`: ASLR無効
- `1`: 一部ランダム化
- `2`: フルランダム化

通常は `2` です。

## 一時的にASLRを無効化して実行

```bash
setarch "$(uname -m)" -R ./build/day01_stack
```

これは学習・観察用です。恒久的にOS設定を変更する必要はありません。
