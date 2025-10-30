; ============================================
; TyranoScript拡張機能 包括的テストファイル
; 全200種類以上のタグの動作確認用
; ============================================

; ============================================
; 1. メッセージ・テキスト関連タグ（15種類）
; ============================================
*test_message

[title name="テストゲーム"]
[cm]

; 基本的なテキスト表示
これは通常のテキストです。[l][r]
クリックして次へ進みます。[p]

[cm]

; グラフ表示
[graph storage="image.png"]

; 改行
改行テスト[r]
次の行です。[l][r]

; ルビ
[ruby text="漢字"]かんじ[endruby][l][r]

; マーク
[mark name="bookmark1"]

; テキストスピード
[delay speed="10"]
ゆっくり表示されます。[l][r]
[resetdelay]

; 文字消去
[er]
[cm]

; ============================================
; 2. メッセージ設定関連タグ（20種類以上）
; ============================================
*test_message_config

; メッセージウィンドウの位置とサイズ
[position left="100" top="400" width="1000" height="200" page="fore"]

; フォント設定
[font size="24" color="0xFF0000" bold="true" italic="false" face="'メイリオ'"]
赤い太字のテキスト[l][r]
[resetfont]

; 文字の縁取り
[font edge="0x000000" shadow="0x666666"]
縁取り文字[l][r]
[resetfont]

; 行間設定
[style align="center" linespacing="10" pitch="5"]
中央寄せテキスト[l][r]
[resetstyle]

; メッセージレイヤの不透明度
[layopt layer="message0" visible="true" opacity="200"]

; デフォルトフォント設定
[deffont size="20" color="0x000000"]
[defstyle align="left" linespacing="6"]

; メッセージ履歴
[history output="false"]
履歴に残らないテキスト[l][r]
[history output="true"]

; 自動モード・スキップモード設定
[autoconfig speed="200" wait="300"]
[skipconfig only_read="true"]

; オートモード開始
[autostart]
[autostop]

; スキップモード開始
[skipstart]
[skipstop]

; 名前表示
[current layer="message0" name="太郎" face="happy"]

[cm]

; ============================================
; 3. ラベル・ジャンプ関連タグ（7種類）
; ============================================
*test_jump

[cm]
; 選択肢リンク
[link storage="test.ks" target="*choice1"]選択肢1[endlink][r]
[link storage="test.ks" target="*choice2"]選択肢2[endlink][r]
[link storage="test.ks" target="*choice3" color="red"]選択肢3（赤）[endlink][r]

; グラフィカルリンク
[glink storage="test.ks" target="*glink1" text="ボタン1" x="100" y="100" width="200" height="50" color="blue"]
[glink storage="test.ks" target="*glink2" text="ボタン2" x="100" y="160" width="200" height="50" color="green"]

; ボタン配置
[button name="btn1" graphic="button.png" storage="test.ks" target="*button1" x="350" y="100"]
[button name="btn2" graphic="button.png" storage="test.ks" target="*button2" x="350" y="160"]

; クリッカブル領域
[clickable x="500" y="100" width="100" height="100" storage="test.ks" target="*clickable1"]

[s]

*choice1
[cm]
選択肢1が選ばれました。[l][r]
[jump storage="test.ks" target="*after_choice"]

*choice2
[cm]
選択肢2が選ばれました。[l][r]
[call storage="sub_scenario.ks" target="*subroutine"]
[jump storage="test.ks" target="*after_choice"]

*choice3
[cm]
選択肢3が選ばれました。[l][r]
[jump storage="test.ks" target="*after_choice"]

*after_choice
[cm]
選択後の処理です。[l][r]

; ============================================
; 4. キャラクター関連タグ（14種類）
; ============================================
*test_character

[cm]

; キャラクター登録
[chara_new name="yuki" storage="yuki_normal.png" jname="ユキ"]
[chara_new name="akane" storage="akane_smile.png" jname="アカネ" color="0xFF6B9D"]

; キャラクター表示
[chara_show name="yuki" left time="1000" wait="true"]
[chara_show name="akane" right time="1000" wait="true"]

#yuki
ユキ「こんにちは！」[l][r]

#akane
アカネ「はじめまして！」[l][r]

; キャラクター移動
[chara_move name="yuki" left="300" time="500" anim="true"]
[chara_move name="akane" left="500" time="500" anim="true"]

; キャラクター変形
[chara_mod name="yuki" storage="yuki_happy.png" time="300"]

; 差分パーツ変更
[chara_part name="yuki" part="mouth" storage="mouth_smile.png"]

; キャラクター設定変更
[chara_config ptext="chara_name_area"]

; 表情変更
[chara_face name="yuki" face="sad" time="200"]

; キャラクター非表示
[chara_hide name="yuki" time="500" wait="true"]

; 全キャラクター非表示
[chara_hide_all time="1000" wait="true"]

; キャラクターレイヤー操作
[chara_layer name="yuki" zindex="10"]

; キャラクター削除
[chara_delete name="yuki"]

[cm]

; ============================================
; 5. 画像・レイヤ関連タグ（15種類以上）
; ============================================
*test_image

[cm]

; 画像表示
[image layer="0" storage="object.png" x="100" y="100" visible="true"]
[image layer="1" storage="item.png" x="200" y="200" visible="true" time="500"]

; 画像削除
[freeimage layer="0" time="300"]

; レイヤー設定
[layopt layer="0" visible="true" left="50" top="50" opacity="255"]

; レイヤーメッセージ
[layermessage layer="0" text="レイヤーメッセージ" color="white" size="20" x="100" y="100"]

; 裏画面操作
[backlay]
[image layer="0" storage="back.png" page="back"]
[trans time="1000" method="crossfade"]
[wt]

; フェード操作
[fadein storage="fade.png" time="1000" wait="true"]
[fadeout time="1000" wait="true"]

; フリーレイヤー
[freelayer layer="0"]

; レイヤー複製
[coplayer sourcelayer="0" targetlayer="1"]

; pimage（画像テキスト）
[pimage layer="0" storage="pimage.png" x="100" y="100" dx="0" dy="0" time="1000"]

; ptext（固定テキスト）
[ptext layer="0" text="固定テキスト" x="100" y="300" size="20" color="0xFFFFFF"]

; mtext（演出テキスト）
[mtext layer="0" text="演出テキスト" x="100" y="350" size="24" color="0xFF0000" time="1000" in_effect="fadeIn"]

; テキストオフ
[er]

[cm]

; ============================================
; 6. 背景関連タグ（15種類以上）
; ============================================
*test_background

[cm]

; 背景変更
[bg storage="room.jpg" time="1000" wait="true" method="crossfade"]

; 背景のみ変更（キャラクター維持）
[bg storage="night.jpg" time="500"]

; 動画背景
[movie storage="bg_movie.mp4" loop="true" volume="50"]
[stop_movie]

; カメラ背景（AR）
[bgcamera]
[stop_bgcamera]

; 前景画像
[fg storage="foreground.png" time="500"]

; 背景レイヤー操作
[layopt layer="base" visible="true" opacity="255"]

; Live2D背景
[live2d_new name="bg_live2d" storage="model/"]
[live2d_show name="bg_live2d"]
[live2d_motion name="bg_live2d" motion="idle"]
[live2d_delete name="bg_live2d"]

; フィルター効果
[filter layer="base" blur="5" brightness="1.2" contrast="1.1"]
[free_filter layer="base"]

; セピアフィルター
[sepia layer="base"]

; グレースケール
[grayscale layer="base"]

[cm]

; ============================================
; 7. トランジション関連タグ（7種類）
; ============================================
*test_transition

[cm]

; 基本トランジション
[bg storage="bg1.jpg"]
[trans time="1000" method="crossfade"]
[wt]

; マスクトランジション
[mask time="1000" effect="fadeIn" graphic="mask.png"]
[mask_off]

; ユニバーサルトランジション
[curtain time="2000" graphic="curtain.png" rule="rule.png"]
[curtain_off]

; 画面を揺らす
[quake time="1000" hmax="10" vmax="10" wait="true"]

; スクロール
[scroll speed="5" direction="left"]
[stop_scroll]

; ズーム
[zoom layer="0" scale="2.0" time="1000"]

[cm]

; ============================================
; 8. システム関連タグ（30種類以上）
; ============================================
*test_system

[cm]

; メニュー表示
[role_button name="menu" graphic="menu.png" x="10" y="10"]

; セーブ・ロード
[save]
[load]

; タイトルに戻る
; [title_back]

; ゲーム終了
; [close]

; ウェイト
[wait time="1000"]
[wait_cancel]

; クリック待ち
[l]
[p]

; シナリオ停止
; [s]

; リセット
; [reset]

; コンフィグ画面
[config_menu]

; バックログ
[backlog]

; セーブ画面カスタマイズ
[saveconfig save_num="10" autosave="true"]

; ロード画面カスタマイズ
[loadconfig]

; メニューボタン
[menu_button x="10" y="10" graphic="menu.png" storage="" target="*menu"]

; クイックセーブ
[quicksave]
[quickload]

; スナップショット
[snapshot name="snap1"]

; ダイアログ表示
[dialog text="確認メッセージ" type="confirm" target="*yes" cancel_target="*no"]

; ウェブページを開く
[web url="https://tyrano.jp"]

; アプリ内ブラウザ
[showwebview url="https://tyrano.jp" x="100" y="100" width="800" height="600"]
[closewebview]

; スクリーンショット
[screenshot name="ss1"]

; ゲーム情報設定
[gameconfig setting="setting.ks"]

; システム変数
[sysinfo]

; バージョン情報
[version_check]

[cm]

; ============================================
; 9. 変数・制御関連タグ（10種類以上）
; ============================================
*test_control

[cm]

; 変数操作
[eval exp="f.player_name = 'プレイヤー'"]
[eval exp="f.score = 100"]
[eval exp="f.flag_met = true"]
[eval exp="f.items = []"]
[eval exp="f.items.push('剣')"]

; 変数表示
プレイヤー名: &f.player_name[l][r]
スコア: &f.score[l][r]

; 条件分岐
[if exp="f.score >= 100"]
    スコアが100以上です。[l][r]
[elsif exp="f.score >= 50"]
    スコアが50以上です。[l][r]
[else]
    スコアが50未満です。[l][r]
[endif]

; 条件分岐（ignore版）
[ignore exp="f.score < 50"]
スコアが50以上の場合のみ表示[l][r]
[endignore]

; Switch文
[eval exp="f.choice = 2"]
[switch cond="f.choice"]
[case value="1"]
    選択肢1[l][r]
[case value="2"]
    選択肢2[l][r]
[default]
    その他[l][r]
[endswitch]

; サブルーチン呼び出し
[call storage="sub.ks" target="*subroutine"]

; サブルーチンから戻る
; [return]

; JavaScriptブロック
[iscript]
// JavaScriptを直接記述
f.calculated = 0;
for (var i = 0; i < 10; i++) {
    f.calculated += i;
}
console.log("計算結果: " + f.calculated);
[endscript]

計算結果: &f.calculated[l][r]

; TJSブロック
[tjs]
// TJS記述
var result = 1 + 2 + 3;
[endtjs]

; 変数クリア
[clearvar]
[clearsysvar]

; メモリ解放
[free name="temp_var"]

[cm]

; ============================================
; 10. サウンド関連タグ（20種類以上）
; ============================================
*test_sound

[cm]

; BGM再生
[playbgm storage="bgm.mp3" loop="true" volume="100"]

; BGM停止
[stopbgm]

; BGMフェードアウト
[fadeoutbgm time="2000"]

; BGMフェードイン
[fadeinbgm storage="bgm.mp3" time="2000" loop="true"]

; BGM設定
[bgmopt volume="80"]

; 効果音再生
[playse storage="se.mp3" volume="100" loop="false" buf="0"]

; 効果音停止
[stopse buf="0"]

; 全効果音停止
[stopse buf="all"]

; 効果音フェードアウト
[fadeoutse time="1000" buf="0"]

; 音声再生
[playvoice storage="voice.mp3" volume="100"]

; 音声停止
[stopvoice]

; 環境音再生
[playbgm storage="ambient.mp3" loop="true" volume="50"]

; サウンドバッファ設定
[sound_config buf="10"]

; 音量の一括設定
[volume_config bgm="80" se="100" voice="100"]

; オーディオスプライト
[audiosprite storage="sprite.mp3" start="0" duration="2000"]

; 音声の録音
[record name="rec1"]
[stop_record]

; 録音再生
[playrecord name="rec1"]

; オーディオフィルター
[audio_filter type="lowpass" frequency="1000"]

[cm]

; ============================================
; 11. マクロ関連タグ（3種類）
; ============================================
*test_macro

[cm]

; マクロ定義
[macro name="greeting"]
こんにちは！[l][r]
良い一日を！[l][r]
[endmacro]

; マクロ使用
[greeting]

; パラメータ付きマクロ
[macro name="say_name"]
私の名前は %name です。[l][r]
[endmacro]

[say_name name="太郎"]

; JavaScript読み込み
[loadjs storage="custom.js"]

; CSS読み込み
[loadcss file="custom.css"]

[cm]

; ============================================
; 12. アニメーション関連タグ（10種類以上）
; ============================================
*test_animation

[cm]

; 画像を配置
[image layer="0" storage="character.png" x="100" y="100" visible="true"]

; アニメーション
[anim layer="0" left="300" top="200" time="1000" effect="easeInOutQuad"]
[wa]

; キーフレームアニメーション定義
[keyframe name="bounce"]
[frame p="0%" x="0" y="0"]
[frame p="50%" x="0" y="-50"]
[frame p="100%" x="0" y="0"]
[endkeyframe]

; キーフレームアニメーション実行
[kanim layer="0" keyframe="bounce" time="1000" count="infinite"]

; アニメーション待機
[wa]

; アニメーション停止
[stop_anim layer="0"]

; イージング設定
[anim layer="0" opacity="128" time="500" easing="easeInQuad"]
[wa]

; ストップモーション
[stopaction layer="0"]

; レイヤーアニメーション
[layeranim layer="0" rotate="360" time="2000"]
[wa]

; スプライトアニメーション
[sprite_new name="sprite1" storage="sprite.png" x="100" y="100"]
[sprite_animate name="sprite1" cell_width="64" cell_height="64" cell_number="8" time="1000"]

; パーティクル効果
[particle layer="0" storage="particle.png" count="100"]
[stop_particle layer="0"]

[cm]

; ============================================
; 13. 3D機能関連タグ（20種類以上）
; ============================================
*test_3d

[cm]

; 3D初期化
[3d_init bgcolor="0x000000" width="800" height="600"]

; 3Dモデル登録
[3d_model_new name="model1" storage="model.gltf"]

; 3Dモデル表示
[3d_model_show name="model1" x="0" y="0" z="0"]

; 3Dモデル非表示
[3d_model_hide name="model1"]

; 3Dモデル削除
[3d_model_delete name="model1"]

; 3Dモデル移動
[3d_model_pos name="model1" x="10" y="5" z="-20" time="1000"]

; 3Dモデル回転
[3d_model_rot name="model1" x="0" y="90" z="0" time="500"]

; 3Dモデルスケール
[3d_model_scale name="model1" x="2" y="2" z="2" time="500"]

; 3Dカメラ位置
[3d_camera_pos x="0" y="10" z="30" time="1000"]

; 3Dカメラ向き
[3d_camera_lookat x="0" y="0" z="0"]

; 3Dライト設定
[3d_light_new name="light1" type="directional" color="0xFFFFFF" intensity="1.0"]
[3d_light_pos name="light1" x="10" y="10" z="10"]

; 3Dアニメーション
[3d_model_anim name="model1" anim="walk" loop="true"]

; 3Dシーン背景
[3d_scene storage="scene.gltf"]

; VR対応
[vr_init]
[vr_start]
[vr_stop]

; AR対応
[3d_ar_start]
[3d_ar_stop]

; 3D物理演算
[3d_physics_init]
[3d_physics_add name="model1" type="box" mass="1.0"]

[cm]

; ============================================
; 14. プラグイン関連タグ（4種類）
; ============================================
*test_plugin

[cm]

; プラグイン読み込み
[loadplugin name="test_plugin"]

; プラグイン機能使用
[plugin name="test_plugin" action="execute"]

; プラグイン設定
[plugin_config name="test_plugin" setting="value"]

; プラグインイベント
[plugin_event name="test_plugin" event="custom_event"]

[cm]

; ============================================
; 15. デバッグ関連タグ（7種類）
; ============================================
*test_debug

[cm]

; デバッグ出力
[trace exp="'デバッグメッセージ'"]
[trace exp="f.score"]

; 変数ダンプ
[dump target="f"]

; アラート表示
[alert text="アラートメッセージ"]

; ログ出力
[log text="ログメッセージ"]

; ブレークポイント
[breakpoint]

; デバッグモード設定
[debug mode="true"]

; パフォーマンス測定
[performance name="test1"]
; 測定対象の処理
[performance_end name="test1"]

[cm]

; ============================================
; 16. AR機能関連タグ（6種類）
; ============================================
*test_ar

[cm]

; カメラ背景
[bgcamera]

; AR開始
[3d_ar_start]

; QRコード設定
[qr_config size="200" color="0x000000" bgcolor="0xFFFFFF"]

; QRコード表示
[qr_show data="https://tyrano.jp" x="100" y="100"]

; QRコード非表示
[qr_hide]

; ARマーカー検出
[ar_marker_detect marker="marker1" target="*marker_found"]

[cm]

; ============================================
; 17. 多言語関連タグ（4種類）
; ============================================
*test_localization

[cm]

; 言語設定
[localize lang="ja"]

; テキスト読み上げ
[speak text="こんにちは、世界" lang="ja" voice="female"]

; 翻訳テキスト
[trans_text key="greeting"]

; 言語切替メニュー
[lang_menu x="100" y="100"]

[cm]

; ============================================
; 18. その他の高度な機能
; ============================================
*test_advanced

[cm]

; HTML埋め込み
[html]
<div style="color: red; font-size: 24px;">
    HTML埋め込みテスト
</div>
[endhtml]

; ふきだし表示
[fuki_start top="-200" left="0" sippo_top="30" sippo_left="50" sippo="top" max_width="400"]
[fuki_chara name="yuki" face="default"]
ふきだしテスト[l][r]
[fuki_end]

; ノベルモード・ADVモード切替
[novel_mode]
[adv_mode]

; テキストエリア
[edit name="input1" placeholder="入力してください" x="100" y="100" width="300" height="30"]

; チェックボックス
[checkbox name="check1" value="1" text="オプション1" x="100" y="150"]

; ラジオボタン
[radio name="radio1" value="1" text="選択肢1" x="100" y="200"]
[radio name="radio1" value="2" text="選択肢2" x="100" y="230"]

; フォーム送信
[commit target="*form_submit"]

; テーブル表示
[table x="100" y="100" width="400"]
[tr][td]セル1[endtd][td]セル2[endtd][endtr]
[tr][td]セル3[endtd][td]セル4[endtd][endtr]
[endtable]

; スライダー
[slider name="slider1" min="0" max="100" value="50" x="100" y="300"]

; プログレスバー
[progress name="progress1" value="70" max="100" x="100" y="350"]

; タイマー
[timer name="timer1" time="10000" target="*timeout"]

; 乱数生成
[random name="rand1" min="1" max="100"]
乱数: &rand1[l][r]

[cm]

; ============================================
; テスト完了
; ============================================
*test_complete

[cm]
すべてのタグのテストが完了しました。[l][r]

; 変数表示テスト
&f.player_name さん、お疲れ様でした！[l][r]

[s]

