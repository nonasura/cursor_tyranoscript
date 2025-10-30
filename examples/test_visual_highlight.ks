; ============================================
; 視覚的シンタックスハイライト確認用ファイル
; このファイルでカラーリングを目視確認できます
; ============================================

; ============================================
; テストケース1: ラベルのハイライト
; ============================================

*start
*scene_01_opening
*test_label_123
*選択肢_結果_good
*エンディング
*_private_label
*UPPERCASE_LABEL

; 期待: すべてのラベルが同じ色（オレンジ/黄色）でハイライトされる

; ============================================
; テストケース2: コメントのハイライト
; ============================================

; これは行コメントです
; ========================================
; セクション区切りコメント
; ========================================
*label ; ラベルの後のコメント
[bg storage="room.jpg"] ; タグの後のコメント
テキスト ; テキストの後のコメント

; 期待: セミコロン以降がすべてコメント色（グレー/緑）になる

; ============================================
; テストケース3: タグのカテゴリ別ハイライト
; ============================================

; --- メッセージ・テキストタグ ---
[l]
[p]
[r]
[cm]
[er]
[graph storage="graph.png"]
[ruby text="漢字"]かんじ[endruby]
[mark name="bookmark"]
[delay speed="10"]
[resetdelay]

; --- キャラクタータグ ---
[chara_new name="yuki" storage="yuki.png" jname="ユキ"]
[chara_show name="yuki" left time="1000"]
[chara_hide name="yuki" time="500"]
[chara_move name="yuki" left="300" time="800"]
[chara_mod name="yuki" storage="yuki_happy.png"]
[chara_part name="yuki" part="mouth" storage="smile.png"]
[chara_face name="yuki" face="happy"]
[chara_hide_all time="1000"]
[chara_config ptext="name_area"]
[chara_delete name="yuki"]

; --- 背景タグ ---
[bg storage="room.jpg" time="1000"]
[movie storage="video.mp4" loop="true"]
[stop_movie]
[fg storage="foreground.png"]

; --- Live2Dタグ ---
[live2d_new name="model1" storage="model/"]
[live2d_show name="model1"]
[live2d_motion name="model1" motion="idle"]
[live2d_delete name="model1"]

; --- レイヤ・画像タグ ---
[image layer="0" storage="image.png" x="100" y="100"]
[freeimage layer="0"]
[layopt layer="0" visible="true" opacity="255"]
[ptext layer="0" text="テキスト" x="100" y="100"]
[mtext layer="0" text="演出テキスト" x="100" y="150"]
[fadein storage="fade.png" time="1000"]
[fadeout time="1000"]

; --- トランジションタグ ---
[trans time="1000" method="crossfade"]
[wt]
[quake time="500" hmax="10" vmax="10"]
[mask time="1000" effect="fadeIn"]
[mask_off]

; --- システムタグ ---
[title name="ゲームタイトル"]
[save]
[load]
[menu]
[wait time="1000"]
[wait_cancel]
[s]
[role_button name="menu" graphic="menu.png"]
[dialog text="確認" type="confirm"]

; --- 制御構造タグ ---
[eval exp="f.score = 100"]
[if exp="f.score > 50"]
[elsif exp="f.score > 20"]
[else]
[endif]
[switch cond="f.choice"]
[case value="1"]
[default]
[endswitch]
[call storage="sub.ks" target="*sub"]
[return]
[jump storage="next.ks" target="*start"]

; --- サウンドタグ ---
[playbgm storage="bgm.mp3" loop="true"]
[stopbgm]
[fadeoutbgm time="2000"]
[fadeinbgm storage="bgm.mp3" time="2000"]
[playse storage="se.mp3" buf="0"]
[stopse buf="0"]
[playvoice storage="voice.mp3"]
[stopvoice]

; --- マクロタグ ---
[macro name="greeting"]
こんにちは！[l][r]
[endmacro]
[loadjs storage="script.js"]
[loadcss file="style.css"]

; --- アニメーションタグ ---
[anim layer="0" left="300" time="1000"]
[wa]
[keyframe name="bounce"]
[frame p="0%" x="0"]
[frame p="100%" x="100"]
[endkeyframe]
[kanim layer="0" keyframe="bounce" time="1000"]
[stop_anim layer="0"]

; --- 3Dタグ ---
[3d_init bgcolor="0x000000"]
[3d_model_new name="model" storage="model.gltf"]
[3d_model_show name="model"]
[3d_model_hide name="model"]
[3d_model_pos name="model" x="0" y="0" z="0"]
[3d_camera_pos x="0" y="10" z="30"]
[3d_light_new name="light1" type="directional"]

; --- ARタグ ---
[bgcamera]
[stop_bgcamera]
[3d_ar_start]
[3d_ar_stop]
[qr_show data="https://tyrano.jp"]
[qr_hide]

; --- プラグインタグ ---
[loadplugin name="plugin1"]
[plugin name="plugin1" action="execute"]

; --- デバッグタグ ---
[trace exp="'debug message'"]
[dump target="f"]
[alert text="alert!"]
[log text="log message"]

; --- UIタグ ---
[link storage="next.ks" target="*next"]リンク[endlink]
[glink storage="next.ks" target="*next" text="ボタン" x="100" y="100"]
[button name="btn1" graphic="button.png" storage="next.ks" target="*next"]
[clickable x="100" y="100" width="100" height="100" storage="next.ks" target="*click"]

; --- その他の高度なタグ ---
[localize lang="ja"]
[speak text="こんにちは" lang="ja"]
[html]
<div>HTML</div>
[endhtml]
[fuki_start]
[fuki_chara name="yuki"]
[fuki_end]

; 期待: 各カテゴリのタグが適切な色でハイライトされる

; ============================================
; テストケース4: 変数参照のハイライト
; ============================================

; 変数設定
[eval exp="f.player_name = 'プレイヤー'"]
[eval exp="f.score = 100"]
[eval exp="f.hp = 50"]
[eval exp="sf.system_flag = true"]
[eval exp="tf.temp_data = 'temp'"]

; 変数参照
プレイヤー名: &f.player_name
スコア: &f.score 点
HP: &f.hp
システムフラグ: &sf.system_flag
テンポラリ: &tf.temp_data

; 文中での変数参照
こんにちは、&f.player_name さん！あなたのスコアは &f.score 点です。

; 複雑な変数参照
[eval exp="f.items = ['sword', 'shield']"]
アイテム: &f.items[0]

; 期待: &で始まる変数参照が青/紫色でハイライトされる

; ============================================
; テストケース5: タグの入れ子と複合構造
; ============================================

; 単純な入れ子
[if exp="f.score > 100"]
    スコアが高いです。[l][r]
    [if exp="f.level > 5"]
        レベルも高いです。[l][r]
    [endif]
[endif]

; 複雑な入れ子
[if exp="f.flag1 == true"]
    [if exp="f.flag2 == true"]
        [if exp="f.flag3 == true"]
            すべてのフラグがtrueです。[l][r]
        [endif]
    [endif]
[endif]

; Switch文の入れ子
[switch cond="f.route"]
[case value="1"]
    ルート1[l][r]
    [if exp="f.score > 50"]
        高スコアルート[l][r]
    [endif]
[case value="2"]
    ルート2[l][r]
[default]
    デフォルトルート[l][r]
[endswitch]

; JavaScriptブロック
[iscript]
// JavaScriptコメント
var total = 0;
for (var i = 0; i < 10; i++) {
    total += i;
}
f.total = total;

if (f.score > 100) {
    console.log("High score!");
}
[endscript]

; マクロの入れ子
[macro name="complex_macro"]
    [if exp="f.hp > 0"]
        HPがあります。[l][r]
        [eval exp="f.hp -= 10"]
    [endif]
[endmacro]

; HTML埋め込み
[html]
<div style="color: red; font-size: 24px;">
    <p>HTMLテスト</p>
    <span>スパン要素</span>
</div>
[endhtml]

; 期待: 入れ子になったタグがすべて正しくハイライトされる

; ============================================
; テストケース6: 特殊文字と記号
; ============================================

; 日本語を含むタグ
[eval exp="f.名前 = '太郎'"]
[eval exp="f.スコア = 100"]

; 記号を含む式
[eval exp="f.total = f.score + f.bonus"]
[eval exp="f.result = f.a * f.b - f.c"]
[eval exp="f.flag = (f.hp > 0 && f.mp > 0)"]
[eval exp="f.items[0] = 'sword'"]
[eval exp="f.data.sub.value = 10"]

; 文字列内の特殊文字
[eval exp="f.message = 'これは\"引用符\"です'"]
[eval exp="f.path = 'C:\\Users\\test\\file.txt'"]

; URL
[web url="https://tyrano.jp/sample.html?id=123&key=value"]

; 期待: 特殊文字や記号が正しく処理される

; ============================================
; テストケース7: エッジケース
; ============================================

; 空のタグ
[]

; パラメータなしタグ
[l][p][r][cm][er]

; 連続したタグ
[l][r][l][r][l][r]

; 長いパラメータ
[bg storage="very_long_filename_with_many_characters_0123456789.jpg" time="1000" wait="true" method="crossfade"]

; 複数行にわたる属性
[image 
    layer="0" 
    storage="image.png" 
    x="100" 
    y="100" 
    visible="true"
]

; コメントとタグの混在
[bg storage="bg.jpg"] ; 背景設定
[chara_show name="yuki" left] ; キャラ表示
*label ; ラベル定義

; 期待: エッジケースでも正しくハイライトされる

; ============================================
; テストケース8: 名前つきテキスト
; ============================================

#太郎
こんにちは！[l][r]

#花子
はじめまして。[l][r]

#ナレーター
その日、世界は変わった。[l][r]

#
名前なしのテキスト[l][r]

; 期待: #で始まる名前が特別な色でハイライトされる

; ============================================
; テストケース9: 属性の種類
; ============================================

; 文字列属性
[bg storage="background.jpg"]
[chara_new name="yuki" jname="ユキ"]

; 数値属性
[image x="100" y="200" opacity="255"]
[wait time="1000"]

; 真偽値属性
[playbgm storage="bgm.mp3" loop="true"]
[chara_show name="yuki" wait="false"]

; 式属性
[if exp="f.score > 100"]
[eval exp="f.total = f.a + f.b"]

; 選択肢属性
[trans method="crossfade"]
[position align="center"]

; 期待: 属性の種類に応じて適切にハイライトされる

; ============================================
; テストケース10: 実際のゲームシーンを模したコード
; ============================================

*game_start

; タイトル設定
[title name="サンプルRPG"]

; 初期化
[eval exp="f.player_name = 'プレイヤー'"]
[eval exp="f.level = 1"]
[eval exp="f.hp = 100"]
[eval exp="f.mp = 50"]
[eval exp="f.gold = 500"]

; BGM開始
[playbgm storage="title.mp3" loop="true"]

; 背景表示
[bg storage="title_bg.jpg" time="2000"]
[wt]

; タイトルロゴ表示
[image layer="0" storage="logo.png" x="200" y="100" visible="true"]
[anim layer="0" opacity="255" time="1000"]
[wa]

; メニュー選択
[cm]
[glink storage="scene1.ks" target="*new_game" text="新しいゲーム" x="300" y="300" width="200" height="50"]
[glink storage="scene1.ks" target="*continue" text="続きから" x="300" y="370" width="200" height="50"]
[glink storage="scene1.ks" target="*config" text="設定" x="300" y="440" width="200" height="50"]
[s]

*new_game
[cm]
[fadeoutbgm time="1000"]
[bg storage="black.jpg" time="1000"]
[wt]

[playbgm storage="field.mp3" loop="true"]
[bg storage="field.jpg" time="2000"]
[wt]

[chara_new name="hero" storage="hero.png" jname="勇者"]
[chara_show name="hero" center time="1000"]

#hero
冒険の始まりだ！[l][r]

[cm]
[jump storage="scene1.ks" target="*field"]

; 期待: 実際のゲームコードが美しくハイライトされる

; ============================================
; テスト完了
; ============================================

; このファイルのすべての要素が正しくハイライトされていれば、
; シンタックスハイライト機能は正常に動作しています。

*end
[s]

