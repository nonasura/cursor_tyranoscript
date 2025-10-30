; ============================================
; TyranoScriptサンプルシナリオ
; このファイルでシンタックスハイライトを確認できます
; ============================================

*start

; タイトル設定
[title name="サンプルゲーム"]

; BGM再生
[playbgm storage="bgm.mp3" loop="true"]

; 背景表示
[bg storage="room.jpg" time="1000"]

; キャラクター登録
[chara_new name="yuki" storage="yuki_normal.png" jname="ユキ"]
[chara_new name="akane" storage="akane_smile.png" jname="アカネ"]

; キャラクター表示
[chara_show name="yuki" left]

; メッセージウィンドウの設定
[position left="100" top="400" width="1000" height="200"]

; テキスト表示
これはTyranoScriptのサンプルです。[l][r]
シンタックスハイライトが正しく動作しているか確認できます。[l][r]

; 変数の使用例
[eval exp="f.player_name = 'プレイヤー'"]
こんにちは、&f.player_name さん！[l][r]

; キャラクター切り替え
[chara_hide name="yuki"]
[chara_show name="akane" center]

#akane
アカネ「はじめまして！」[l][r]
アカネ「よろしくお願いします。」[p]

[cm]

; 条件分岐の例
[eval exp="f.score = 100"]

[if exp="f.score >= 100"]
    スコアが100以上です。[l][r]
[elsif exp="f.score >= 50"]
    スコアが50以上です。[l][r]
[else]
    スコアが50未満です。[l][r]
[endif]

[cm]

; 選択肢の例
好きな色は？[l][r]
[cm]

[link storage="sample.ks" target="*red"]赤[endlink][r]
[link storage="sample.ks" target="*blue"]青[endlink][r]
[link storage="sample.ks" target="*green"]緑[endlink][r]

[s]

*red
[cm]
赤を選びましたね！[l][r]
[jump storage="sample.ks" target="*common"]

*blue
[cm]
青を選びましたね！[l][r]
[jump storage="sample.ks" target="*common"]

*green
[cm]
緑を選びましたね！[l][r]
[jump storage="sample.ks" target="*common"]

*common
[cm]

; iscriptブロックの例
[iscript]
// JavaScriptを直接記述
f.total = 0;
for (var i = 0; i < 10; i++) {
    f.total += i;
}
[endscript]

計算結果: &f.total[l][r]

; マクロの例
[macro name="greeting"]
こんにちは！[l][r]
良い一日を！[l][r]
[endmacro]

[greeting]

; ボタンの例
[button name="save_btn" graphic="save.png" storage="" target="*save"]
[button name="load_btn" graphic="load.png" storage="" target="*load"]

[s]

*save
[cm]
[save]
[jump storage="sample.ks" target="*common"]

*load
[cm]
[load]
[jump storage="sample.ks" target="*common"]

*end
ゲーム終了[l][r]
ありがとうございました！[p]

[cm]
[jump storage="title.ks"]

