# インストールガイド

TyranoScript Language Support拡張機能のインストール方法を説明します。

## 方法1: Cursor/VSCodeに直接インストール（推奨）

### ステップ1: 拡張機能フォルダを確認

お使いのOSに応じて、拡張機能のインストール先を確認します：

- **macOS**: `~/.vscode/extensions` または `~/.cursor/extensions`
- **Windows**: `%USERPROFILE%\.vscode\extensions` または `%USERPROFILE%\.cursor\extensions`
- **Linux**: `~/.vscode/extensions` または `~/.cursor/extensions`

### ステップ2: ファイルをコピー

このプロジェクトフォルダ全体を、上記の拡張機能フォルダにコピーします。

```bash
# macOSの例（Cursor用）
cp -r /Users/yuji.kanamaru/products/own/cursor_tyranoscript ~/.cursor/extensions/tyranoscript-language-support

# macOSの例（VSCode用）
cp -r /Users/yuji.kanamaru/products/own/cursor_tyranoscript ~/.vscode/extensions/tyranoscript-language-support
```

### ステップ3: エディタを再起動

Cursor または VSCode を完全に終了して、再起動します。

### ステップ4: 動作確認

1. `.ks` ファイルを開く（または新規作成）
2. 以下のサンプルコードを入力してシンタックスハイライトを確認：

```tyranoscript
*start
[bg storage="background.jpg"]
こんにちは、世界！[l][r]
```

3. スニペットを確認：`label`と入力してTabキーを押す

## 方法2: VSIXパッケージとしてインストール

より正式な方法として、VSIXパッケージを作成してインストールすることもできます。

### 前提条件

Node.jsとnpmがインストールされている必要があります。

### ステップ1: vsceのインストール

```bash
npm install -g @vscode/vsce
```

### ステップ2: 拡張機能のパッケージ化

```bash
cd /Users/yuji.kanamaru/products/own/cursor_tyranoscript
vsce package
```

これにより、`tyranoscript-language-support-1.0.0.vsix` ファイルが生成されます。

### ステップ3: VSIXファイルのインストール

```bash
# Cursor用
cursor --install-extension tyranoscript-language-support-1.0.0.vsix

# VSCode用
code --install-extension tyranoscript-language-support-1.0.0.vsix
```

または、Cursor/VSCodeのUIから：
1. 拡張機能ビューを開く（Cmd+Shift+X / Ctrl+Shift+X）
2. 右上の「...」メニューをクリック
3. 「VSIXからインストール...」を選択
4. 生成された`.vsix`ファイルを選択

## トラブルシューティング

### 拡張機能が認識されない場合

1. **拡張機能フォルダの確認**
   ```bash
   # macOS/Linuxの場合
   ls -la ~/.cursor/extensions/ | grep tyranoscript
   ls -la ~/.vscode/extensions/ | grep tyranoscript
   ```

2. **package.jsonの確認**
   - `package.json`が正しく配置されているか確認
   - JSON構文エラーがないか確認

3. **エディタのログを確認**
   - Cursor/VSCodeで「ヘルプ」→「開発者ツールを表示」
   - コンソールにエラーが表示されていないか確認

4. **完全な再起動**
   - エディタを完全に終了（すべてのウィンドウを閉じる）
   - 必要に応じてプロセスを強制終了
   - 再度起動

### シンタックスハイライトが動作しない場合

1. ファイルの拡張子が`.ks`または`.tjs`であることを確認
2. エディタの右下の言語モードを確認し、「TyranoScript」が選択されているか確認
3. 手動で言語モードを変更：
   - Cmd+K → M（macOS）または Ctrl+K → M（Windows/Linux）
   - 「TyranoScript」を検索して選択

### スニペットが動作しない場合

1. 設定を確認：
   - 「設定」→「エディター: スニペット」が有効になっているか確認
2. プレフィックスを正確に入力してTabキーを押す

## アンインストール

拡張機能を削除したい場合：

```bash
# Cursor用
rm -rf ~/.cursor/extensions/tyranoscript-language-support

# VSCode用
rm -rf ~/.vscode/extensions/tyranoscript-language-support
```

または、エディタの拡張機能ビューから「アンインストール」ボタンをクリックします。

## サポート

問題が解決しない場合は、GitHubのIssuesで報告してください。

