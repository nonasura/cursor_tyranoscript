# TyranoScript Language Support - テストクイックスタート

このガイドでは、TyranoScript Language Support拡張機能のテストを**5分で**開始する方法を説明します。

---

## 🚀 クイックスタート（5分で開始）

### ステップ1: テストスクリプトを実行（1分）

**Windows**:
```powershell
.\scripts\test_extension.ps1 -Test
```

**macOS/Linux**:
```bash
./scripts/test_extension.sh test
```

すべてのテストが合格すれば、拡張機能は正常です！

### ステップ2: 拡張機能をインストール（2分）

**Windows**:
```powershell
.\scripts\test_extension.ps1 -Install
```

**macOS/Linux**:
```bash
./scripts/test_extension.sh install
```

VSCode/Cursorを再起動してください。

### ステップ3: 動作確認（2分）

1. `examples/sample.ks`を開く
2. シンタックスハイライトを確認
3. `label`と入力してTabキーを押す（スニペット展開を確認）

**完了！** 🎉

---

## 📝 詳細なテスト方法

より詳細なテストを実施したい場合は、以下のファイルを参照してください：

### 1. 包括的なテストガイド

**ファイル**: [TEST_GUIDE.md](TEST_GUIDE.md)

**内容**:
- ✓ 手動テスト手順書
- ✓ シンタックスハイライトのテスト
- ✓ スニペットのテスト（100種類以上）
- ✓ インストールテスト
- ✓ トラブルシューティング

### 2. テストスクリプトの詳細

**ファイル**: [scripts/README.md](scripts/README.md)

**内容**:
- ✓ スクリプトの使用方法
- ✓ テスト内容の詳細
- ✓ インストール方法
- ✓ CI/CD統合

### 3. サンプルファイル

**ディレクトリ**: [examples/](examples/)

**ファイル**:
- `sample.ks` - 基本サンプル
- `test_comprehensive.ks` - 全タグカバレッジ（200種類以上）
- `test_visual_highlight.ks` - 視覚的ハイライト確認
- `test_snippets.ks` - スニペットテスト

---

## 🎯 テストの種類

### 1. 自動テスト（推奨）

```powershell
# Windows
.\scripts\test_extension.ps1 -Test

# macOS/Linux
./scripts/test_extension.sh test
```

**テスト内容**:
- [x] ファイル構造のチェック
- [x] package.jsonの検証
- [x] シンタックスファイルの検証
- [x] スニペットファイルの検証
- [x] サンプルファイルのチェック
- [x] VSCode/Cursorの検出

**所要時間**: 約10秒

### 2. 手動テスト（詳細確認）

**手順**:
1. [TEST_GUIDE.md](TEST_GUIDE.md)を開く
2. チェックリストに従ってテスト
3. 結果を記録

**テスト内容**:
- [x] シンタックスハイライトの視覚的確認
- [x] スニペット展開のテスト
- [x] エッジケースの確認
- [x] 複数のカラーテーマでの確認

**所要時間**: 約30分

### 3. 統合テスト（実際の使用）

**手順**:
1. 実際のゲームプロジェクトを開く
2. `.ks`ファイルを編集
3. シンタックスハイライトとスニペットを使用
4. 問題がないか確認

**所要時間**: プロジェクトによる

---

## ✅ テストチェックリスト（最小限）

拡張機能が正しく動作するための最小限のチェックリスト：

### インストール後
- [ ] 拡張機能が有効になっている
- [ ] `.ks`ファイルを開くと「TyranoScript」モードになる
- [ ] `.tjs`ファイルを開くと「TyranoScript」モードになる

### シンタックスハイライト
- [ ] ラベル（`*start`）が色分けされる
- [ ] コメント（`;コメント`）が色分けされる
- [ ] タグ（`[tag]`）が色分けされる
- [ ] 変数参照（`&f.variable`）が色分けされる

### スニペット
- [ ] `label`と入力してTabキーで`*label_name`が展開される
- [ ] `bg`と入力してTabキーで`[bg storage="" time=""]`が展開される
- [ ] `if`と入力してTabキーで`[if exp=""]...[endif]`が展開される

**すべてチェックできれば、拡張機能は正常に動作しています！**

---

## 🐛 問題が見つかった場合

### 1. まず試すこと

1. **VSCode/Cursorを再起動**
2. **拡張機能を再インストール**
   ```powershell
   # アンインストール
   .\scripts\test_extension.ps1 -Uninstall
   
   # インストール
   .\scripts\test_extension.ps1 -Install
   ```
3. **言語モードを手動で設定**
   - VSCode右下の言語モード表示をクリック
   - 「TyranoScript」を選択

### 2. トラブルシューティングガイド

**ファイル**: [TEST_GUIDE.md - トラブルシューティング](TEST_GUIDE.md#トラブルシューティング)

よくある問題と解決方法が記載されています。

### 3. 問題を報告

GitHub Issuesで報告してください：

**報告に含める情報**:
- OS（Windows/macOS/Linux）
- VSCode/Cursorのバージョン
- 拡張機能のバージョン
- 問題の詳細（スクリーンショット推奨）
- 再現手順

---

## 📊 テスト結果の例

### 成功例

```
================================================
  テスト結果サマリー
================================================

✓ ファイル構造: 合格
✓ package.json: 合格
✓ シンタックスファイル: 合格
✓ スニペットファイル: 合格
✓ サンプルファイル: 合格
✓ VSCode/Cursor検出: 合格

ℹ 合格: 6 / 6
✓ すべてのテストに合格しました！
```

### 失敗例

```
================================================
  テスト結果サマリー
================================================

✓ ファイル構造: 合格
✗ package.json: 不合格
  → フィールド 'publisher' が見つかりません
✓ シンタックスファイル: 合格
✓ スニペットファイル: 合格
✓ サンプルファイル: 合格
⚠ VSCode/Cursor検出: スキップ

ℹ 合格: 4 / 6
⚠ いくつかのテストが失敗しました
```

失敗した項目を修正してから再テストしてください。

---

## 🎓 さらに学ぶ

### TyranoScriptについて

- [公式サイト](https://tyrano.jp/)
- [タグリファレンス V6](https://tyrano.jp/tag/)
- [Wiki](https://wiki.tyrano.jp/)

### VSCode拡張機能開発

- [Extension API](https://code.visualstudio.com/api)
- [Language Extensions](https://code.visualstudio.com/api/language-extensions/overview)
- [Snippet Guide](https://code.visualstudio.com/docs/editor/userdefinedsnippets)

---

## 📞 サポート

質問や問題がある場合：

1. **ドキュメントを確認**: [TEST_GUIDE.md](TEST_GUIDE.md)、[README.md](README.md)
2. **Issuesを検索**: 同じ問題が報告されていないか確認
3. **新しいIssueを作成**: 問題の詳細を記載

---

**Last Updated**: 2025-10-30

**次のステップ**: [TEST_GUIDE.md](TEST_GUIDE.md)で詳細なテスト手順を確認してください。

