# ✅ Cursor AI設定完了

TyranoScriptを優先的に使用するための設定が完了しました！

## 📦 追加されたファイル

### 1. `.cursorrules`
**最重要ファイル** - Cursor AIへの動作指示

```
✅ TyranoScriptを最優先で使用
✅ 公式リファレンスに準拠
✅ ベストプラクティスを自動適用
✅ 代替実装は最終手段のみ
```

### 2. `.vscode/settings.json`
エディタの動作設定

```json
{
  "files.associations": {
    "*.ks": "tyranoscript",
    "*.tjs": "tyranoscript"
  },
  "[tyranoscript]": {
    "editor.snippetSuggestions": "top"
  }
}
```

### 3. `.vscode/extensions.json`
推奨拡張機能

```json
{
  "recommendations": [
    "tyranoscript.tyranoscript-language-support"
  ]
}
```

### 4. `CURSOR_RULES.md`
詳細な使い方ガイド

## 🎯 効果

この設定により、Cursorでの開発が劇的に改善されます：

### AI Assistantの動作

| 状況 | AI の動作 |
|------|----------|
| `.ks`ファイルを編集 | ✅ TyranoScript構文を提案 |
| ゲームシーンを作成 | ✅ TyranoScriptタグを使用 |
| キャラクター操作 | ✅ `chara_show`, `chara_move`等を提案 |
| 選択肢実装 | ✅ `link`, `glink`等を提案 |
| システム機能 | ✅ `save`, `load`, `menu`等を提案 |

### エディタの動作

| 機能 | 動作 |
|------|------|
| ファイル認識 | ✅ `.ks`を自動的にTyranoScriptとして認識 |
| スニペット | ✅ 最優先で表示 |
| 補完 | ✅ タグとスニペットを提案 |
| シンタックスハイライト | ✅ 200種類以上のタグを色分け |

## 🚀 使い方

### 1. プロジェクトを開く

```bash
cd /Users/yuji.kanamaru/products/own/cursor_tyranoscript
cursor .
```

### 2. 新しいシーンを作成

```bash
cursor examples/my_scene.ks
```

### 3. AIに質問する

**例1: キャラクター登場**
```
質問: 「キャラクターが中央に登場するシーンを作って」

AI応答（自動的にTyranoScriptを使用）:
```tyranoscript
*scene_entrance

[chara_show name="protagonist" center time="1000"]
[wait time="500"]

#主人公
こんにちは！[l][r]
```

**例2: 選択肢分岐**
```
質問: 「2つの選択肢を表示して分岐させて」

AI応答:
```tyranoscript
*choice_scene

[cm]
どちらを選びますか？[l][r]
[cm]

[link storage="route_a.ks" target="*start"]選択肢A[endlink][r]
[link storage="route_b.ks" target="*start"]選択肢B[endlink][r]

[s]
```

**例3: Live2D使用**
```
質問: 「Live2Dモデルを表示してモーションを再生して」

AI応答:
```tyranoscript
*live2d_scene

[live2d_new name="character" storage="model"]
[live2d_show name="character" center time="1000"]
[wait time="500"]
[live2d_motion name="character" motion="greeting"]

こんにちは！[l][r]
```

### 4. スニペットを活用

エディタで入力すると、自動的にスニペットが表示されます：

- `chara_show` + Tab → キャラクター表示
- `anim` + Tab → アニメーション
- `live2d_new` + Tab → Live2D登録
- `kanim` + Tab → キーフレームアニメ

## 📚 ドキュメント

| ファイル | 内容 |
|---------|------|
| `CURSOR_RULES.md` | 詳細な使い方ガイド |
| `README.md` | プラグインの機能説明 |
| `QUICKSTART.md` | クイックスタート |
| `UPDATE_SUMMARY.md` | v1.1.0のアップデート内容 |
| `CHANGELOG.md` | バージョン履歴 |

## 🎨 実例

### ゲーム開発の流れ

1. **シーン作成**
```bash
cursor scenario/scene_01.ks
```

2. **AIに相談**
```
「オープニングシーンを作りたい。背景を表示して、
キャラクターが登場し、自己紹介をするシーンを作って」
```

3. **自動生成されるコード（例）**
```tyranoscript
*opening

; 背景表示
[bg storage="room.jpg" time="1000"]
[wait time="500"]

; キャラクター登場
[chara_show name="protagonist" center time="1000"]
[wait time="300"]

; 自己紹介
#主人公
はじめまして！[l][r]
私は主人公です。[l][r]
よろしくお願いします。[p]

[cm]
```

4. **スニペットで調整**
- `trans` + Tab → トランジション追加
- `quake` + Tab → 画面を揺らす
- `filter` + Tab → フィルター効果

## ⚙️ カスタマイズ

### プロジェクト固有のルールを追加

`.cursorrules`ファイルに追加：

```markdown
## 私のプロジェクトのルール

### 命名規則
- シーンファイル: `scene_XX_名前.ks`
- ラベル: `*section_名前`
- 変数: `f.キャメルケース`

### 使用するタグ
- Live2Dを積極的に使用
- ふきだし機能を使用
- 3D機能は使用しない
```

### エディタ設定をカスタマイズ

`.vscode/settings.json`に追加：

```json
{
  "[tyranoscript]": {
    "editor.fontSize": 14,
    "editor.lineHeight": 24
  }
}
```

## 🔍 トラブルシューティング

### AIがTyranoScriptを使わない場合

1. **Cursorを再起動**
2. **プロジェクトを再度開く**
3. **`.cursorrules`が存在することを確認**
```bash
ls -la .cursorrules
```

### スニペットが表示されない場合

1. **プラグインがインストールされているか確認**
```bash
ls ~/.cursor/extensions/ | grep tyranoscript
```

2. **Cursorを再起動**

3. **ファイルがTyranoScriptとして認識されているか確認**
   - エディタ右下の言語モードを確認
   - 「TyranoScript」になっているはず

## 🎉 完了！

これで、CursorでTyranoScriptを優先的に使用する環境が整いました！

### 次のステップ

1. ✅ プラグインをインストール（`./install.sh`）
2. ✅ Cursorを再起動
3. ✅ サンプルファイルを開いて確認（`examples/sample.ks`）
4. ✅ 新しいシーンを作成してAIと対話

---

**Happy TyranoScript Development with Cursor!** 🎮✨

