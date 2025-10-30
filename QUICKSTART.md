# クイックスタートガイド

TyranoScript Language Supportをすぐに使い始めるための簡単なガイドです。

## 0. プロジェクト設定（重要）

このプロジェクトには`.cursorrules`ファイルが含まれており、**TyranoScriptを優先的に使用**するよう設定されています。

Cursorでこのプロジェクトを開くと、AI Assistantが自動的にTyranoScriptを優先します。

詳細：[CURSOR_RULES.md](CURSOR_RULES.md)

## 1. インストール（3分）

### macOS / Linuxの場合

```bash
cd /Users/yuji.kanamaru/products/own/cursor_tyranoscript
./install.sh
```

### Windowsの場合

PowerShellを管理者として開き：

```powershell
cd C:\path\to\cursor_tyranoscript
.\install.ps1
```

### 手動インストール

```bash
# Cursorの場合
cp -r . ~/.cursor/extensions/tyranoscript-language-support

# VSCodeの場合
cp -r . ~/.vscode/extensions/tyranoscript-language-support
```

## 2. エディタを再起動

Cursor または VSCode を完全に終了して再起動します。

## 3. 動作確認（1分）

### サンプルファイルを開く

```bash
# プロジェクトディレクトリにいる場合
cursor examples/sample.ks

# または
code examples/sample.ks
```

### 新規ファイルで試す

1. 新しいファイルを作成: `test.ks`
2. 以下のコードを入力：

```tyranoscript
*start

; これはコメントです
[bg storage="room.jpg"]

#キャラクター名
こんにちは、世界！[l][r]

[if exp="f.score > 100"]
    スコアが高いです[l][r]
[endif]
```

## 4. スニペットを試す（30秒）

新しい行で以下を入力してTabキーを押してください：

- `label` → ラベルの雛形
- `chara_show` → キャラクター表示
- `if` → 条件分岐
- `iscript` → JavaScriptブロック
- `link` → 選択肢リンク

## 5. 主な機能

### シンタックスハイライト ✨

- **ラベル**: `*start` などが特別な色で表示
- **タグ**: `[bg]`, `[chara_show]` などがカテゴリ別に色分け
- **コメント**: `;` で始まる行が薄い色で表示
- **変数**: `&f.variable` が特別な色で表示
- **文字列**: 引用符内の文字列が色分け

### オートクローズ 🔧

- `[` を入力すると自動的に `]` が補完
- `"` を入力すると自動的に `"` が補完
- `{` を入力すると自動的に `}` が補完

### スニペット 🚀

40種類以上の便利なスニペットが利用可能：

#### 基本
- `label`, `jump`, `call`

#### キャラクター
- `chara_new`, `chara_show`, `chara_hide`

#### 背景・演出
- `bg`, `trans`, `wait`

#### サウンド
- `playbgm`, `stopbgm`, `playse`

#### 制御
- `if`, `ifelse`, `iscript`, `macro`

#### UI
- `link`, `button`, `glink`

#### テキスト
- `l`, `p`, `cm`, `font`, `position`

## よくある質問

### Q: シンタックスハイライトが効かない

**A**: 以下を確認してください：
1. ファイルの拡張子が `.ks` または `.tjs` か
2. エディタの右下で言語モードが「TyranoScript」になっているか
3. エディタを完全に再起動したか

### Q: スニペットが動作しない

**A**: プレフィックスを正確に入力してTabキーを押してください。大文字小文字は区別されません。

### Q: 他のテーマでも動作する？

**A**: はい。ダークテーマ、ライトテーマどちらでも適切に表示されるように設計されています。

## 次のステップ

- 📖 詳しいドキュメント: `README.md`
- 🔧 インストールの詳細: `INSTALL.md`
- 📝 サンプルコード: `examples/sample.ks`
- 📋 更新履歴: `CHANGELOG.md`

## 実際のTyranoScript開発

この拡張機能は、TyranoScriptの編集を快適にするためのものです。  
実際のゲーム開発には、TyranoBuilderまたはTyranoScriptの開発環境が必要です。

### 公式リソース

- [TyranoScript公式サイト](https://tyrano.jp/)
- [TyranoBuilderダウンロード](https://tyranobuilder.com/)
- [公式ドキュメント](https://tyrano.jp/home/demo)
- [公式フォーラム](https://tyrano.jp/bbsv2/)

## 問題が発生した場合

GitHubのIssuesで報告してください。または、`INSTALL.md`のトラブルシューティングセクションを参照してください。

---

Happy Coding! 🎮✨

