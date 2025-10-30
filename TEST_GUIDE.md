# TyranoScript Language Support - テストガイド

このドキュメントは、TyranoScript Language Support拡張機能の品質を保証するための包括的なテストガイドです。

## 📋 目次

1. [テスト環境のセットアップ](#テスト環境のセットアップ)
2. [手動テスト手順](#手動テスト手順)
3. [シンタックスハイライトのテスト](#シンタックスハイライトのテスト)
4. [スニペットのテスト](#スニペットのテスト)
5. [インストールテスト](#インストールテスト)
6. [回帰テスト](#回帰テスト)
7. [トラブルシューティング](#トラブルシューティング)

---

## テスト環境のセットアップ

### 前提条件

- **VSCode**: バージョン 1.75.0 以上
- **または Cursor**: 最新版
- **OS**: Windows 10/11, macOS 10.14+, Ubuntu 18.04+

### セットアップ手順

#### 方法1: 開発モードでテスト（推奨）

```bash
# 1. プロジェクトディレクトリに移動
cd cursor_tyranoscript

# 2. 拡張機能フォルダにシンボリックリンクを作成

# Windows（PowerShell - 管理者権限必要）
New-Item -ItemType SymbolicLink -Path "$env:USERPROFILE\.vscode\extensions\tyranoscript-language-support" -Target (Get-Location)

# macOS/Linux
ln -s "$(pwd)" ~/.vscode/extensions/tyranoscript-language-support

# 3. VSCode/Cursorを再起動
```

#### 方法2: パッケージ化してテスト

```bash
# 1. vsceをインストール
npm install -g @vscode/vsce

# 2. パッケージを作成
vsce package

# 3. 生成された.vsixファイルをインストール
code --install-extension tyranoscript-language-support-0.0.1.vsix

# 4. VSCode/Cursorを再起動
```

---

## 手動テスト手順

### テストチェックリスト

#### ✅ 基本機能テスト

- [ ] `.ks`ファイルを開いた時、TyranoScriptモードが自動的に有効になる
- [ ] `.tjs`ファイルを開いた時、TyranoScriptモードが自動的に有効になる
- [ ] ステータスバーに「TyranoScript」と表示される
- [ ] 言語モードのドロップダウンに「TyranoScript」が表示される

#### ✅ シンタックスハイライトテスト

**テストファイル**: `examples/test_comprehensive.ks`

以下の要素が正しく色分けされているか確認：

1. **ラベル** (`*start`, `*test_message`など)
   - [ ] オレンジ/黄色で表示される
   - [ ] `*`マークと名前が含まれる

2. **コメント** (`;`で始まる行)
   - [ ] グレー/緑色で表示される
   - [ ] 行全体がコメント色になる

3. **タグ** (`[tag]`, `[endtag]`)
   - [ ] カテゴリごとに異なる色で表示される
   - [ ] 開始タグと終了タグが対応している

4. **変数参照** (`&f.variable_name`)
   - [ ] 青/紫色で表示される
   - [ ] `&`マークと変数名が含まれる

5. **通常テキスト**
   - [ ] デフォルトの文字色で表示される

#### ✅ タグカテゴリ別テスト

以下の各カテゴリのタグが正しくハイライトされるか確認：

**メッセージ・テキスト（15種類）**
- [ ] `[l]`, `[p]`, `[r]`, `[cm]`
- [ ] `[ruby]`, `[graph]`, `[mark]`
- [ ] `[delay]`, `[resetdelay]`

**キャラクター（14種類）**
- [ ] `[chara_new]`, `[chara_show]`, `[chara_hide]`
- [ ] `[chara_move]`, `[chara_mod]`, `[chara_part]`
- [ ] `[chara_face]`, `[chara_hide_all]`

**背景・画像（30種類以上）**
- [ ] `[bg]`, `[image]`, `[freeimage]`
- [ ] `[layopt]`, `[trans]`, `[wt]`
- [ ] `[movie]`, `[live2d_new]`, `[filter]`

**制御構造（10種類以上）**
- [ ] `[if]`, `[elsif]`, `[else]`, `[endif]`
- [ ] `[eval]`, `[iscript]`, `[endscript]`
- [ ] `[call]`, `[return]`, `[jump]`

**サウンド（20種類以上）**
- [ ] `[playbgm]`, `[stopbgm]`, `[fadeoutbgm]`
- [ ] `[playse]`, `[stopse]`, `[playvoice]`

**3D機能（20種類以上）**
- [ ] `[3d_init]`, `[3d_model_new]`, `[3d_model_show]`
- [ ] `[3d_camera_pos]`, `[3d_light_new]`

**その他の高度な機能**
- [ ] `[macro]`, `[html]`, `[fuki_start]`
- [ ] `[loadjs]`, `[loadcss]`, `[plugin]`

---

## スニペットのテスト

### テスト手順

1. **新しい`.ks`ファイルを作成**
   ```
   File > New File > Save As > test_snippets.ks
   ```

2. **各スニペットを順番にテスト**

#### 基本スニペットテスト

| プレフィックス | 期待される展開 | 確認事項 |
|-------------|--------------|---------|
| `label` | `*label_name` | [ ] カーソルが名前部分に |
| `jump` | `[jump storage="" target="*"]` | [ ] storage, target部分がタブで移動可能 |
| `if` | `[if exp=""]...[endif]` | [ ] 条件式部分が選択される |
| `chara_show` | `[chara_show name="" ...]` | [ ] name, left/center/rightが選択可能 |
| `bg` | `[bg storage="" time=""]` | [ ] storage, timeが入力可能 |
| `playbgm` | `[playbgm storage="" loop=""]` | [ ] loop="true|false"が選択可能 |

#### スニペット展開テスト（全100種類）

**ファイル**: `examples/test_snippets.ks`を使用

以下のプレフィックスを入力し、Tabキーで展開されることを確認：

**基本構造（10個）**
- [ ] `label` → ラベル定義
- [ ] `jump` → ジャンプ
- [ ] `call` → サブルーチン呼び出し
- [ ] `return` → リターン
- [ ] `eval` → 変数操作
- [ ] `if` → 条件分岐
- [ ] `ifelse` → If-Else分岐
- [ ] `switch` → Switch文
- [ ] `iscript` → JavaScriptブロック
- [ ] `macro` → マクロ定義

**キャラクター（14個）**
- [ ] `chara_new` → キャラクター登録
- [ ] `chara_show` → キャラクター表示
- [ ] `chara_hide` → キャラクター非表示
- [ ] `chara_move` → キャラクター移動
- [ ] `chara_mod` → キャラクター変更
- [ ] `chara_part` → 差分パーツ変更
- [ ] `chara_config` → キャラクター設定
- [ ] `chara_face` → 表情変更
- [ ] `chara_hide_all` → 全キャラクター非表示
- [ ] `chara_layer` → レイヤー設定
- [ ] `chara_delete` → キャラクター削除

**背景・演出（15個）**
- [ ] `bg` → 背景変更
- [ ] `trans` → トランジション
- [ ] `wt` → トランジション待ち
- [ ] `quake` → 画面を揺らす
- [ ] `mask` → マスクトランジション
- [ ] `filter` → フィルター効果
- [ ] `image` → 画像表示
- [ ] `freeimage` → 画像削除
- [ ] `layopt` → レイヤ設定

**サウンド（10個）**
- [ ] `playbgm` → BGM再生
- [ ] `stopbgm` → BGM停止
- [ ] `fadeoutbgm` → BGMフェードアウト
- [ ] `playse` → 効果音再生
- [ ] `stopse` → 効果音停止
- [ ] `playvoice` → 音声再生
- [ ] `wait` → ウェイト

**UI要素（10個）**
- [ ] `link` → 選択肢リンク
- [ ] `glink` → グラフィカル選択肢
- [ ] `button` → ボタン配置
- [ ] `clickable` → クリック可能領域
- [ ] `menu` → メニュー表示
- [ ] `dialog` → ダイアログ表示

**テキスト制御（15個）**
- [ ] `l` → クリック待ち
- [ ] `p` → 改ページ
- [ ] `cm` → メッセージクリア
- [ ] `position` → メッセージウィンドウ位置
- [ ] `font` → フォント設定
- [ ] `resetfont` → フォントリセット
- [ ] `ptext` → 固定テキスト
- [ ] `ruby` → ルビ

**その他（26個以上）**
- [ ] `live2d_new` → Live2Dモデル登録
- [ ] `movie` → 動画再生
- [ ] `anim` → アニメーション
- [ ] `3d_init` → 3D初期化
- [ ] `save` → セーブ画面
- [ ] `load` → ロード画面

### スニペット機能テスト

- [ ] **Tab移動**: プレースホルダー間をTabで移動できる
- [ ] **選択肢**: `${1|option1,option2|}`形式の選択肢が表示される
- [ ] **デフォルト値**: `${1:default}`形式のデフォルト値が入力されている
- [ ] **IntelliSense**: 入力中にスニペット候補が表示される
- [ ] **説明文**: 各スニペットに日本語の説明が表示される

---

## シンタックスハイライトのテスト

### 視覚的確認テスト

**テストファイル**: `examples/test_visual_highlight.ks`

#### テストケース1: ラベルのハイライト

```tyranoscript
*start
*scene_01
*test_label_123
*選択肢_結果
```

**確認項目**:
- [ ] すべてのラベルが同じ色でハイライトされる
- [ ] `*`マークも含めてハイライトされる
- [ ] 日本語、英数字、アンダースコアが使用可能

#### テストケース2: コメントのハイライト

```tyranoscript
; 行コメント
; ========================================
; セクション区切り
; ========================================
*label ; ラベルの後のコメント
[tag] ; タグの後のコメント
```

**確認項目**:
- [ ] `;`以降がすべてコメント色になる
- [ ] 装飾的なコメント（`====`など）も正しく表示される

#### テストケース3: タグの入れ子

```tyranoscript
[if exp="f.score > 100"]
    [if exp="f.level > 5"]
        高スコア＆高レベル[l][r]
    [endif]
[endif]

[iscript]
if (f.flag) {
    console.log("test");
}
[endscript]
```

**確認項目**:
- [ ] 入れ子になったタグが正しくハイライトされる
- [ ] `[iscript]`ブロック内のJavaScriptが適切にハイライトされる

#### テストケース4: 変数参照

```tyranoscript
&f.player_name
&sf.system_data
&tf.temp_value
変数の値: &f.score です。
```

**確認項目**:
- [ ] `&f.`, `&sf.`, `&tf.`で始まる変数が正しくハイライトされる
- [ ] 変数名にアンダースコアやドットが含まれる場合も対応

#### テストケース5: 複雑な式

```tyranoscript
[eval exp="f.total = f.score + f.bonus"]
[if exp="f.hp > 0 && f.mp > 10"]
[eval exp="f.items[0] = 'sword'"]
```

**確認項目**:
- [ ] `exp`属性内の式が適切にハイライトされる
- [ ] 演算子（`+`, `>`, `&&`など）が認識される

---

## インストールテスト

### テスト環境

- [ ] **Windows 10/11** - VSCode
- [ ] **Windows 10/11** - Cursor
- [ ] **macOS** - VSCode
- [ ] **macOS** - Cursor
- [ ] **Linux (Ubuntu)** - VSCode

### インストール方法別テスト

#### 方法1: シンボリックリンク

**Windows (PowerShell - 管理者権限)**:
```powershell
New-Item -ItemType SymbolicLink -Path "$env:USERPROFILE\.vscode\extensions\tyranoscript-language-support" -Target "C:\path\to\cursor_tyranoscript"
```

**macOS/Linux**:
```bash
ln -s /path/to/cursor_tyranoscript ~/.vscode/extensions/tyranoscript-language-support
```

**確認項目**:
- [ ] エラーなくシンボリックリンクが作成される
- [ ] VSCode再起動後、拡張機能が認識される
- [ ] 拡張機能一覧に「TyranoScript Language Support」が表示される

#### 方法2: パッケージインストール

```bash
npm install -g @vscode/vsce
vsce package
code --install-extension tyranoscript-language-support-0.0.1.vsix
```

**確認項目**:
- [ ] `vsce package`がエラーなく完了する
- [ ] `.vsix`ファイルが生成される
- [ ] インストールコマンドが成功する
- [ ] 拡張機能が有効になる

#### 方法3: 手動コピー

**Windows**:
```powershell
Copy-Item -Recurse -Path ".\cursor_tyranoscript" -Destination "$env:USERPROFILE\.vscode\extensions\tyranoscript-language-support"
```

**macOS/Linux**:
```bash
cp -r ./cursor_tyranoscript ~/.vscode/extensions/tyranoscript-language-support
```

**確認項目**:
- [ ] フォルダが正しくコピーされる
- [ ] 必要なファイルがすべて含まれる（package.json, syntaxes/, snippets/など）

---

## 回帰テスト

### 更新時の確認事項

拡張機能を更新した際は、以下を必ず確認：

#### シンタックス定義の更新時

- [ ] 既存のタグがすべて正しく動作する
- [ ] 新しいタグが追加されている
- [ ] 正規表現が正しく動作する（VSCode Developer Tools のScope Inspectorで確認）

#### スニペットの更新時

- [ ] 既存のスニペットが壊れていない
- [ ] 新しいスニペットが正しく展開される
- [ ] プレフィックスが重複していない

#### package.jsonの更新時

- [ ] バージョン番号が正しく更新されている
- [ ] `engines.vscode`が正しい
- [ ] `contributes`セクションが正しい

---

## トラブルシューティング

### よくある問題と解決方法

#### 問題1: 拡張機能が認識されない

**症状**: `.ks`ファイルを開いてもTyranoScriptモードにならない

**解決方法**:
1. VSCode/Cursorを完全に再起動する
2. 拡張機能が有効になっているか確認（拡張機能一覧で確認）
3. `package.json`の`contributes.languages`セクションを確認
4. 開発者ツールでエラーを確認（Help > Toggle Developer Tools）

#### 問題2: シンタックスハイライトが正しく動作しない

**症状**: タグやラベルが色分けされない

**解決方法**:
1. `syntaxes/tyranoscript.tmLanguage.json`が正しく配置されているか確認
2. JSONの構文エラーがないか確認（JSONLintなどで検証）
3. カラーテーマを変更して確認
4. Scope Inspectorで確認（Ctrl+Shift+P > "Developer: Inspect Editor Tokens and Scopes"）

#### 問題3: スニペットが展開されない

**症状**: プレフィックスを入力してもスニペットが表示されない

**解決方法**:
1. `snippets/tyranoscript.json`が正しく配置されているか確認
2. JSONの構文エラーがないか確認
3. IntelliSense設定を確認（`editor.snippetSuggestions: "top"`を設定）
4. ファイルの言語モードが「TyranoScript」になっているか確認

#### 問題4: パッケージ化に失敗する

**症状**: `vsce package`コマンドがエラーになる

**解決方法**:
1. `package.json`の必須フィールドを確認（name, version, publisher, engines）
2. `publisher`フィールドが設定されているか確認
3. `README.md`が存在するか確認
4. エラーメッセージを確認し、不足しているフィールドを追加

---

## テスト結果の記録

### テスト実施日: _______________

### テスト実施者: _______________

### テスト環境

- OS: _______________
- VSCode/Cursorバージョン: _______________
- 拡張機能バージョン: _______________

### テスト結果サマリー

| テストカテゴリ | 合格 | 失敗 | スキップ | 備考 |
|--------------|-----|-----|---------|------|
| 基本機能 | ☐ | ☐ | ☐ | |
| シンタックスハイライト | ☐ | ☐ | ☐ | |
| スニペット | ☐ | ☐ | ☐ | |
| インストール | ☐ | ☐ | ☐ | |

### 発見された問題

1. **問題**: 
   - **重要度**: High / Medium / Low
   - **再現手順**: 
   - **期待される動作**: 
   - **実際の動作**: 

2. **問題**: 
   - **重要度**: High / Medium / Low
   - **再現手順**: 
   - **期待される動作**: 
   - **実際の動作**: 

---

## 次のステップ

テスト完了後:

1. [ ] すべてのテストケースが合格していることを確認
2. [ ] 発見された問題をGitHub Issuesに登録
3. [ ] `CHANGELOG.md`を更新
4. [ ] バージョン番号を更新（`package.json`）
5. [ ] リリースノートを作成
6. [ ] リリース

---

## 参考資料

- [VSCode Extension API](https://code.visualstudio.com/api)
- [TextMate Language Grammars](https://macromates.com/manual/en/language_grammars)
- [VSCode Snippet Syntax](https://code.visualstudio.com/docs/editor/userdefinedsnippets)
- [TyranoScript 公式タグリファレンス](https://tyrano.jp/tag/)

---

**Last Updated**: 2025-10-30

