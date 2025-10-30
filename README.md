# TyranoScript Language Support

TyranoScriptのための言語サポート拡張機能です。

**バージョン: 0.0.1（開発中）**

## 機能

- **シンタックスハイライト**: TyranoScriptの構文を色分けして表示
- **オートコンプリート**: スニペットによる補完機能
- **コメントサポート**: `;`による行コメント
- **括弧の自動補完**: `[]`, `{}`, `()`の自動クローズ

## サポートするファイル拡張子

- `.ks` - TyranoScriptシナリオファイル
- `.tjs` - TyranoScript TJSファイル

## シンタックスハイライトの機能

### タグのカテゴリ分け（[公式リファレンス](https://tyrano.jp/tag/)準拠）

- **メッセージ・テキスト**: l, p, graph, r, cm, ruby, mark など（15種類）
- **メッセージ設定**: position, font, delay, autostart, skipstart など（20種類以上）
- **ラベル・ジャンプ**: jump, link, button, glink, clickable など（7種類）
- **キャラクター**: chara_new, chara_show, chara_hide, chara_part, chara_move など（14種類）
- **画像・レイヤ**: image, freeimage, layopt, fadein, fadeout など（15種類以上）
- **背景**: bg, movie, live2d_new, live2d_show, filter など（15種類以上）
- **トランジション**: trans, wt, quake, mask など（7種類）
- **システム**: menu, save, load, wait, role, dialog など（30種類以上）
- **変数・制御**: eval, if, switch, call, return など（10種類以上）
- **サウンド**: playbgm, playse, fadeoutbgm, bgmopt など（20種類以上）
- **マクロ**: macro, loadjs, loadcss など（3種類）
- **アニメーション**: anim, kanim, keyframe, wa など（10種類以上）
- **3D機能**: 3d_init, 3d_model_new, 3d_camera_pos など（20種類以上）
- **プラグイン**: loadplugin, plugin など（4種類）
- **デバッグ**: trace, dump, alert など（7種類）
- **AR機能**: bgcamera, 3d_ar_start, qr_config など（6種類）
- **多言語**: localize, speak など（4種類）

**合計200種類以上のタグに対応**

### その他の構文要素

- **ラベル**: `*label_name`
- **コメント**: `;コメント`
- **変数参照**: `&variable_name`
- **テキスト**: 通常のテキスト表示

## スニペット

**100種類以上**の便利なスニペットを用意しています。以下のプレフィックスを入力してTabキーで展開できます：

### 基本構造

- `label` - ラベルの定義
- `jump` - シナリオジャンプ
- `call` - サブルーチン呼び出し
- `return` - サブルーチンから戻る

### キャラクター操作

- `chara_new` - キャラクター登録
- `chara_show` - キャラクター表示
- `chara_hide` - キャラクター非表示
- `chara_move` - キャラクター移動
- `chara_hide_all` - 全キャラクター非表示
- `chara_part` - 差分パーツ変更
- `chara_config` - キャラクター設定

### 背景・演出

- `bg` - 背景変更
- `trans` - トランジション
- `wt` - トランジション待ち
- `quake` - 画面を揺らす
- `mask` - マスクトランジション
- `filter` - フィルター効果

### Live2D

- `live2d_new` - Live2Dモデル登録
- `live2d_show` - Live2Dモデル表示
- `live2d_motion` - Live2Dモーション再生

### 動画・HTML

- `movie` - 動画再生
- `stop_movie` - 動画停止
- `html` - HTML埋め込み

### サウンド

- `playbgm` - BGM再生
- `stopbgm` - BGM停止
- `playse` - 効果音再生
- `wait` - ウェイト

### 制御構造

- `if` - 条件分岐
- `ifelse` - If-Else分岐
- `switch` - Switch文
- `iscript` - JavaScriptブロック
- `macro` - マクロ定義
- `eval` - 変数操作

### UI要素

- `link` - 選択肢リンク
- `button` - ボタン配置
- `glink` - グラフィカル選択肢
- `clickable` - クリック可能領域
- `role` - システムボタン
- `menu` - メニュー表示
- `dialog` - ダイアログ表示

### テキスト制御

- `l` - クリック待ち
- `p` - 改ページ
- `cm` - メッセージクリア
- `position` - メッセージウィンドウ位置
- `font` - フォント設定
- `ptext` - 固定テキスト
- `mtext` - 演出テキスト
- `ruby` - ルビ
- `delay` - 文字表示速度
- `resetfont` - フォントリセット

### ふきだし

- `fuki_start` - ふきだしモード開始
- `fuki_chara` - ふきだしキャラ設定

### アニメーション

- `anim` - アニメーション
- `kanim` - キーフレームアニメーション
- `keyframe` - キーフレーム定義
- `wa` - アニメーション待ち
- `stop_anim` - アニメーション停止

### レイヤ・画像

- `image` - 画像表示
- `freeimage` - 画像削除
- `layopt` - レイヤ設定
- `backlay` - 裏画面切り替え
- `fadein` - フェードイン
- `fadeout` - フェードアウト

### 3D機能

- `3d_init` - 3D機能初期化
- `3d_model_new` - 3Dモデル登録
- `3d_model_show` - 3Dモデル表示
- `3d_camera_pos` - 3Dカメラ位置

### AR機能

- `bgcamera` - カメラ映像を背景に
- `stop_bgcamera` - カメラ映像停止

### システム

- `save` - セーブ画面
- `load` - ロード画面
- `title` - タイトルへ戻る
- `autostart` - オートモード開始
- `skipstart` - スキップモード開始
- `web` - Webページを開く

### その他

- `localize` - 多言語対応
- `loadjs` - JavaScript読み込み
- `loadcss` - CSS読み込み
- `trace` - デバッグ出力

## Cursor AI設定

このプロジェクトには、**TyranoScriptを優先的に使用する**ための`.cursorrules`ファイルが含まれています。

Cursorでこのプロジェクトを開くと、AI Assistantは自動的に：
- TyranoScript構文を優先提案
- 公式リファレンスに準拠したコード生成
- このプラグインのスニペットを活用

詳細は[CURSOR_RULES.md](CURSOR_RULES.md)を参照してください。

## インストール方法

### 開発モードでのインストール

1. このフォルダをVSCodeの拡張機能フォルダにコピー：
   - Windows: `%USERPROFILE%\.vscode\extensions`
   - macOS/Linux: `~/.vscode/extensions`

2. VSCodeを再起動

### パッケージ化してインストール

```bash
# vsce（VSCode Extension Manager）をインストール
npm install -g @vscode/vsce

# 拡張機能をパッケージ化
vsce package

# 生成された.vsixファイルをインストール
code --install-extension tyranoscript-language-support-1.0.0.vsix
```

## 使い方

1. `.ks`または`.tjs`ファイルを開く
2. 自動的にTyranoScriptモードが有効になります
3. スニペットを使う場合は、プレフィックスを入力してTabキーを押します

## TyranoScriptについて

TyranoScriptは、プログラミングの知識がなくても、ビジュアルノベル/ノベルゲームを作成できる無料のスクリプトエンジンです。

公式サイト: https://tyrano.jp/

## テスト

拡張機能のテストについては、以下のドキュメントを参照してください：

- **[TESTING.md](TESTING.md)** - テストクイックスタート（5分で開始）
- **[TEST_GUIDE.md](TEST_GUIDE.md)** - 詳細なテスト手順書
- **[TEST_SUMMARY.md](TEST_SUMMARY.md)** - テスト実施サマリー

### クイックテスト

```powershell
# Windows
.\scripts\test_extension.ps1 -Test

# macOS/Linux
./scripts/test_extension.sh test
```

すべてのテストが合格すれば、拡張機能は正常に動作しています！

## ライセンス

MIT License

## 貢献

バグ報告や機能リクエストは、GitHubのIssuesでお願いします。

