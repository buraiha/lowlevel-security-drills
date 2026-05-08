# 02. 学習ロードマップ

## Phase 1: Cとメモリ

### Day 1: スタック変数を見る

目的:

- ローカル変数のアドレスを見る
- 配列と変数が近いメモリに置かれることを観察する
- ASLRの影響を見る

対象:

- `src/day01_stack/`

### Day 2: ポインタと配列

目的:

- 配列アクセスがメモリアドレス計算であることを理解する
- 範囲外アクセスがCでは自動的に止まらないことを観察する

対象:

- `src/day02_pointer_array/`

### Day 3: strcpyの危険性

目的:

- コピー先サイズを知らない関数の危険性を理解する
- 長すぎる入力でプログラムが壊れることを観察する

対象:

- `src/day03_strcpy/`

## Phase 2: GDBで見る

### Day 4: GDB基本操作

目的:

- break / run / next / print / info registers / x を使う
- スタック上のバイト列を見る

対象:

- `docs/03_gdb_cheatsheet.md`

### Day 5: 関数呼び出しとスタックフレーム

目的:

- call / ret を見る
- rbp / rsp を見る
- スタックフレームを理解する

対象:

- `src/day05_frame/`

## Phase 3: メモリ破壊の本体

### Day 6: 隣の変数を書き換える

目的:

- バッファを超えた書き込みが隣接データを壊すことを理解する
- 認証・権限フラグをメモリ上に安易に置く危険性を知る

対象:

- `src/day06_overwrite_var/`

### Day 7: クラッシュを読む

目的:

- segmentation faultを読む
- backtraceを見る
- レジスタとスタックを確認する

対象:

- `src/day03_strcpy/`
- `docs/03_gdb_cheatsheet.md`

## Phase 4: バイナリを見る

### Day 8: ELFを読む

目的:

- ELFヘッダ、セクション、プログラムヘッダを見る

コマンド:

```bash
file ./build/day05_frame
readelf -h ./build/day05_frame
readelf -S ./build/day05_frame
readelf -l ./build/day05_frame
```

### Day 9: 逆アセンブル

目的:

- 関数が機械語でどう表現されているかを見る

コマンド:

```bash
objdump -d -M intel ./build/day05_frame | less
```

## Phase 5: 防御機構

### Day 10: stack protector

目的:

- stack canaryによる検出を理解する

### Day 11: NX / executable stack

目的:

- スタックを実行不可にする意味を理解する

### Day 12: ASLR

目的:

- アドレスランダム化が何を守っているか理解する

## Phase 6: 安全な実装へ戻す

### Day 13: snprintfによる安全なコピー

目的:

- サイズを明示してコピーする
- 切り詰めが発生することも考慮する

対象:

- `src/day13_safe_copy/`

### Day 14: コンパイラ警告を読む

目的:

- `-Wall -Wextra` の警告を読む
- `_FORTIFY_SOURCE` の意味を知る
