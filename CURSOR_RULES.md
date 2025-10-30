# Cursor AI設定ガイド

このドキュメントでは、Cursorでこのプラグインを使用する際の設定について説明します。

## 🎯 基本方針

このプロジェクトでは、**TyranoScriptを最優先**で使用します。

`.cursorrules`ファイルにより、Cursor AIは以下のように動作します：

1. **TyranoScriptファイル（`.ks`, `.tjs`）を扱う場合**
   - 常にTyranoScript構文を使用
   - 公式タグリファレンスに準拠
   - このプラグインのスニペットを活用

2. **プラグイン自体の開発**
   - JSON、Markdown、Shell Scriptを使用
   - VSCode拡張機能の標準に従う

3. **代替実装（最終手段）**
   - TyranoScriptが物理的に使用できない場合のみ
   - テスト自動化、ビルドツールなど

## 📁 設定ファイル

### 1. `.cursorrules`

Cursor AIへの指示を含む最重要ファイルです。

**主な内容：**
- TyranoScriptを優先的に使用するルール
- コーディングガイドライン
- ベストプラクティス
- 例外的に代替実装を使用できる状況

### 2. `.vscode/settings.json`

エディタの動作設定です。

**主な設定：**
```json
{
  "files.associations": {
    "*.ks": "tyranoscript",
    "*.tjs": "tyranoscript"
  },
  "[tyranoscript]": {
    "editor.snippetSuggestions": "top"  // スニペットを最優先表示
  }
}
```

### 3. `.vscode/extensions.json`

推奨する拡張機能のリストです。

## 💡 使い方

### プロジェクトを開く

```bash
cd /Users/yuji.kanamaru/products/own/cursor_tyranoscript
cursor .
```

Cursorがプロジェクトを開くと、自動的に：
1. `.cursorrules`を読み込み
2. TyranoScript優先モードで動作
3. `.ks`ファイルに対してスニペット補完を提供

### AIとの対話例

#### ✅ 良い例（TyranoScriptが使われる）

**質問：**
> 「キャラクターが左から登場して、セリフを言うシーンを作って」

**AI応答：**
```tyranoscript
*scene_entrance

[chara_show name="protagonist" left time="1000"]
[wait time="500"]

#主人公
こんにちは！[l][r]
よろしくお願いします。[p]

[cm]
```

#### ✅ 良い例（選択肢の実装）

**質問：**
> 「3つの選択肢を表示して、それぞれ異なるシーンに飛ぶようにして」

**AI応答：**
```tyranoscript
*choice_scene

[cm]
どの道を選びますか？[l][r]
[cm]

[glink text="森の道" storage="scene_forest.ks" target="*start" x="300" y="200"]
[glink text="街の道" storage="scene_town.ks" target="*start" x="300" y="250"]
[glink text="山の道" storage="scene_mountain.ks" target="*start" x="300" y="300"]

[s]
```

#### ⚠️ 注意が必要な例

**質問：**
> 「キャラクター管理システムを作って」

**AI応答（望ましい）：**
```tyranoscript
; キャラクター登録マクロ
[macro name="register_character"]
[chara_new name="%name" storage="%storage" jname="%jname"]
[chara_face name="%name" face="%face" storage="%face_storage"]
[endmacro]

; 使用例
[register_character name="yuki" storage="yuki_normal.png" jname="ユキ" face="smile" face_storage="yuki_smile.png"]
```

**AI応答（避けるべき）：**
```javascript
// ❌ TyranoScriptファイルでJavaScriptは避ける
class CharacterManager {
  // ...
}
```

### 新しいサンプルを作成する場合

1. `examples/`ディレクトリに`.ks`ファイルを作成
2. TyranoScript構文で記述
3. このプラグインのスニペットを活用して確認

```bash
cursor examples/new_sample.ks
```

ファイル内で：
- `label` + Tab → ラベル作成
- `chara_show` + Tab → キャラクター表示
- `if` + Tab → 条件分岐

## 🔧 カスタマイズ

### プロジェクト固有のルールを追加

`.cursorrules`ファイルを編集して、プロジェクト固有のルールを追加できます：

```markdown
## プロジェクト固有のルール

### 命名規則
- ラベル名はスネークケース: `*scene_01_opening`
- 変数名はキャメルケース: `f.playerName`

### 使用するタグの制限
- 古いタグ（V4）は使用しない
- 常に最新のV6タグを使用する
```

### エディタ設定のカスタマイズ

`.vscode/settings.json`を編集：

```json
{
  "[tyranoscript]": {
    "editor.tabSize": 4,           // タブサイズを4に変更
    "editor.wordWrap": "wordWrapColumn",
    "editor.wordWrapColumn": 100   // 100文字で折り返し
  }
}
```

## 🚀 効果

この設定により：

✅ Cursor AIは常にTyranoScriptを優先提案  
✅ `.ks`ファイルで自動的にスニペット補完  
✅ 公式リファレンスに準拠したコード生成  
✅ 一貫性のあるコーディングスタイル  
✅ プロジェクトのベストプラクティスを自動適用  

## 📚 関連ドキュメント

- `.cursorrules` - AI動作の詳細ルール
- `README.md` - プラグインの機能説明
- `QUICKSTART.md` - クイックスタートガイド
- [TyranoScript公式リファレンス](https://tyrano.jp/tag/)

## ❓ FAQ

### Q: JavaScriptを使いたい場合は？

A: TyranoScriptの`[iscript]`タグ内でJavaScriptを使用できます：

```tyranoscript
[iscript]
// ここにJavaScriptを記述
f.total = 0;
for (var i = 0; i < 10; i++) {
    f.total += i;
}
[endscript]

結果: &f.total[l][r]
```

### Q: 他の言語で実装したい機能がある場合は？

A: まず、TyranoScriptで実現できないか検討してください：

1. **マクロで実現できるか確認**
2. **プラグイン機能を検討**（`[loadplugin]`）
3. **JavaScriptブロック（`[iscript]`）で実現**
4. それでも無理な場合、代替実装を検討

### Q: VSCodeでも使える？

A: はい、VSCodeでも同じ設定が使えます。ただし、`.cursorrules`はCursor固有なので、VSCodeでは読み込まれません。

---

**TyranoScriptファーストで、快適なノベルゲーム開発を！** 🎮✨

