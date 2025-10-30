# テストスクリプト

TyranoScript Language Support拡張機能のテストとインストールを自動化するスクリプトです。

## 📁 スクリプト一覧

### 1. `test_extension.ps1` (Windows用)
### 2. `test_extension.sh` (macOS/Linux用)

これらのスクリプトは、拡張機能の品質を保証するための包括的なテストとインストール機能を提供します。

---

## 🚀 使用方法

### Windows (PowerShell)

```powershell
# テストを実行
.\scripts\test_extension.ps1 -Test

# 拡張機能をインストール
.\scripts\test_extension.ps1 -Install

# 拡張機能をアンインストール
.\scripts\test_extension.ps1 -Uninstall

# パッケージ化（.vsixファイル作成）
.\scripts\test_extension.ps1 -Package

# テストとインストールを一度に実行
.\scripts\test_extension.ps1 -All
```

**注意**: シンボリックリンクを作成する場合は、**管理者権限**でPowerShellを起動してください。

### macOS/Linux (Bash)

```bash
# テストを実行
./scripts/test_extension.sh test

# 拡張機能をインストール
./scripts/test_extension.sh install

# 拡張機能をアンインストール
./scripts/test_extension.sh uninstall

# パッケージ化（.vsixファイル作成）
./scripts/test_extension.sh package

# テストとインストールを一度に実行
./scripts/test_extension.sh all
```

---

## 🧪 テスト内容

スクリプトは以下のテストを自動的に実行します：

### 1. ファイル構造のチェック

必須ファイルが存在するか確認：
- ✓ `package.json`
- ✓ `README.md`
- ✓ `LICENSE`
- ✓ `syntaxes/tyranoscript.tmLanguage.json`
- ✓ `snippets/tyranoscript.json`
- ✓ `language-configuration.json`

### 2. package.jsonの検証

- ✓ 必須フィールド（name, version, publisher, engines, contributes）の存在確認
- ✓ バージョン番号の表示

### 3. シンタックスファイルの検証

- ✓ `scopeName`が`source.tyranoscript`であることを確認
- ✓ パターンが定義されているか確認

### 4. スニペットファイルの検証

- ✓ スニペットが定義されているか確認
- ✓ 主要なスニペット（label, jump, if, chara_show, bg）の存在確認

### 5. サンプルファイルのチェック

- ✓ `examples/sample.ks`
- ✓ `examples/test_comprehensive.ks`
- ✓ `examples/test_visual_highlight.ks`
- ✓ `examples/test_snippets.ks`

### 6. VSCode/Cursorの検出

- ✓ VSCodeがインストールされているか確認
- ✓ Cursorがインストールされているか確認
- ✓ バージョン情報の表示

---

## 📦 インストール方法

### 方法1: シンボリックリンク（推奨）

**利点**:
- 開発時に便利（ソースコードの変更がすぐに反映される）
- ディスク容量を節約

**手順**:

**Windows**:
```powershell
# 管理者権限でPowerShellを起動
.\scripts\test_extension.ps1 -Install
```

**macOS/Linux**:
```bash
./scripts/test_extension.sh install
```

スクリプトは以下を実行します：
1. `~/.vscode/extensions/tyranoscript-language-support`へのシンボリックリンクを作成
2. 失敗した場合は、ディレクトリをコピー
3. インストール完了メッセージを表示

### 方法2: パッケージ化（.vsixファイル）

**利点**:
- 配布が簡単
- マーケットプレイスへの公開準備

**前提条件**:
```bash
npm install -g @vscode/vsce
```

**手順**:

**Windows**:
```powershell
.\scripts\test_extension.ps1 -Package
```

**macOS/Linux**:
```bash
./scripts/test_extension.sh package
```

生成された`.vsix`ファイルをインストール：
```bash
code --install-extension tyranoscript-language-support-0.0.1.vsix
```

---

## 🔍 テスト出力例

```
================================================
  TyranoScript Language Support - Test Script  
================================================

ℹ 全体のテストを実行しています...

ℹ ファイル構造をチェックしています...
✓ package.json が存在します
✓ README.md が存在します
✓ LICENSE が存在します
✓ syntaxes/tyranoscript.tmLanguage.json が存在します
✓ snippets/tyranoscript.json が存在します
✓ language-configuration.json が存在します

ℹ package.json を検証しています...
✓ フィールド 'name' が存在します
✓ フィールド 'version' が存在します
✓ フィールド 'publisher' が存在します
✓ フィールド 'engines' が存在します
✓ フィールド 'contributes' が存在します
ℹ バージョン: 0.0.1

ℹ シンタックスファイルを検証しています...
✓ scopeName が正しく設定されています
✓ パターンが定義されています（10 個）

ℹ スニペットファイルを検証しています...
✓ スニペットが定義されています（100 個）
✓ スニペット 'label' が存在します
✓ スニペット 'jump' が存在します
✓ スニペット 'if' が存在します
✓ スニペット 'chara_show' が存在します
✓ スニペット 'bg' が存在します

ℹ サンプルファイルをチェックしています...
✓ examples/sample.ks が存在します（127 行）
✓ examples/test_comprehensive.ks が存在します（500 行）
✓ examples/test_visual_highlight.ks が存在します（450 行）
✓ examples/test_snippets.ks が存在します（350 行）

ℹ VSCode/Cursorの検出...
✓ VSCode が検出されました
ℹ バージョン: 1.85.0

================================================
  テスト結果サマリー
================================================

ℹ 合格: 6 / 6
✓ すべてのテストに合格しました！

================================================
```

---

## 🛠️ トラブルシューティング

### Windows: 「スクリプトの実行がシステムで無効になっている」エラー

PowerShellの実行ポリシーを変更する必要があります：

```powershell
# 現在のポリシーを確認
Get-ExecutionPolicy

# ポリシーを変更（管理者権限必要）
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Windows: シンボリックリンクの作成に失敗

**原因**: 管理者権限が必要です

**解決方法**:
1. PowerShellを**管理者として実行**
2. スクリプトを再実行

または、開発者モードを有効にする：
1. 設定 > 更新とセキュリティ > 開発者向け
2. 「開発者モード」をオンにする

### macOS/Linux: 「Permission denied」エラー

スクリプトに実行権限を付与：

```bash
chmod +x scripts/test_extension.sh
```

### jqがインストールされていない警告

**影響**: 詳細なJSON検証がスキップされますが、基本的なテストは実行されます

**インストール方法**:

**Windows**:
```powershell
# Chocolateyを使用
choco install jq

# またはScoopを使用
scoop install jq
```

**macOS**:
```bash
brew install jq
```

**Linux (Ubuntu/Debian)**:
```bash
sudo apt-get install jq
```

### vsceがインストールされていない

パッケージ化機能を使用する場合は、vsceが必要です：

```bash
npm install -g @vscode/vsce
```

---

## 📋 チェックリスト

リリース前に確認すべき項目：

### コードの品質
- [ ] すべてのテストが合格する
- [ ] ファイル構造が正しい
- [ ] package.jsonが正しく設定されている
- [ ] シンタックスファイルが有効なJSON
- [ ] スニペットファイルが有効なJSON

### ドキュメント
- [ ] README.mdが最新
- [ ] CHANGELOG.mdが更新されている
- [ ] サンプルファイルが動作する

### インストール
- [ ] 開発モードでインストールできる
- [ ] パッケージ化できる
- [ ] VSCode/Cursorで認識される

### 動作確認
- [ ] シンタックスハイライトが正しく動作する
- [ ] スニペットが正しく展開される
- [ ] `.ks`ファイルが自動認識される
- [ ] `.tjs`ファイルが自動認識される

---

## 🔄 CI/CD統合

これらのスクリプトは、CI/CDパイプラインでも使用できます：

### GitHub Actions の例

```yaml
name: Test Extension

on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Install dependencies
        run: sudo apt-get install jq
      - name: Run tests
        run: ./scripts/test_extension.sh test
```

---

## 📚 関連ドキュメント

- [TEST_GUIDE.md](../TEST_GUIDE.md) - 詳細なテストガイド
- [INSTALL.md](../INSTALL.md) - インストール手順
- [README.md](../README.md) - プロジェクト概要

---

**Last Updated**: 2025-10-30

