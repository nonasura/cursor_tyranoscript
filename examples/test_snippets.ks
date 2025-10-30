; ============================================
; スニペットテスト用ファイル
; このファイルでスニペットを実際に試すことができます
; ============================================

; ============================================
; スニペットのテスト方法
; ============================================
; 1. このファイルを VSCode/Cursor で開く
; 2. 下記の「テストエリア」で各プレフィックスを入力
; 3. Tabキーを押してスニペットが展開されることを確認
; 4. プレースホルダー間をTabで移動できることを確認
; 5. 選択肢が表示される場合は、選択できることを確認
; ============================================

; ============================================
; テストエリア1: 基本構造（10個）
; ============================================

; [ ] label を入力してTabキーを押す
; 期待: *label_name が展開され、名前部分が選択される


; [ ] jump を入力してTabキーを押す
; 期待: [jump storage="" target="*"] が展開される


; [ ] call を入力してTabキーを押す
; 期待: [call storage="" target="*"] が展開される


; [ ] return を入力してTabキーを押す
; 期待: [return] が展開される


; [ ] eval を入力してTabキーを押す
; 期待: [eval exp=""] が展開され、式部分が選択される


; [ ] if を入力してTabキーを押す
; 期待: [if exp=""]...[endif] が展開される


; [ ] ifelse を入力してTabキーを押す
; 期待: [if exp=""]...[else]...[endif] が展開される


; [ ] switch を入力してTabキーを押す
; 期待: [switch cond=""]...[endswitch] が展開される


; [ ] iscript を入力してTabキーを押す
; 期待: [iscript]...[endscript] が展開される


; [ ] macro を入力してTabキーを押す
; 期待: [macro name=""]...[endmacro] が展開される


; ============================================
; テストエリア2: キャラクター（14個）
; ============================================

; [ ] chara_new を入力してTabキーを押す
; 期待: [chara_new name="" storage="" jname=""] が展開される


; [ ] chara_show を入力してTabキーを押す
; 期待: [chara_show name="" left/center/right が選択可能] が展開される


; [ ] chara_hide を入力してTabキーを押す
; 期待: [chara_hide name="" time=""] が展開される


; [ ] chara_move を入力してTabキーを押す
; 期待: [chara_move name="" left="" time=""] が展開される


; [ ] chara_mod を入力してTabキーを押す
; 期待: [chara_mod name="" storage=""] が展開される


; [ ] chara_part を入力してTabキーを押す
; 期待: [chara_part name="" part="" storage=""] が展開される


; [ ] chara_config を入力してTabキーを押す
; 期待: [chara_config ptext=""] が展開される


; [ ] chara_face を入力してTabキーを押す
; 期待: [chara_face name="" face=""] が展開される


; [ ] chara_hide_all を入力してTabキーを押す
; 期待: [chara_hide_all time=""] が展開される


; [ ] chara_layer を入力してTabキーを押す
; 期待: [chara_layer name="" zindex=""] が展開される


; [ ] chara_delete を入力してTabキーを押す
; 期待: [chara_delete name=""] が展開される


; ============================================
; テストエリア3: 背景・画像（15個）
; ============================================

; [ ] bg を入力してTabキーを押す
; 期待: [bg storage="" time=""] が展開される


; [ ] trans を入力してTabキーを押す
; 期待: [trans time="" method=""] が展開される


; [ ] wt を入力してTabキーを押す
; 期待: [wt] が展開される


; [ ] quake を入力してTabキーを押す
; 期待: [quake time="" hmax="" vmax=""] が展開される


; [ ] mask を入力してTabキーを押す
; 期待: [mask time="" effect=""] が展開される


; [ ] filter を入力してTabキーを押す
; 期待: [filter layer="" blur=""] が展開される


; [ ] image を入力してTabキーを押す
; 期待: [image layer="" storage="" x="" y=""] が展開される


; [ ] freeimage を入力してTabキーを押す
; 期待: [freeimage layer=""] が展開される


; [ ] layopt を入力してTabキーを押す
; 期待: [layopt layer="" visible="" opacity=""] が展開される


; [ ] ptext を入力してTabキーを押す
; 期待: [ptext layer="" text="" x="" y=""] が展開される


; [ ] mtext を入力してTabキーを押す
; 期待: [mtext layer="" text="" x="" y=""] が展開される


; [ ] fadein を入力してTabキーを押す
; 期待: [fadein storage="" time=""] が展開される


; [ ] fadeout を入力してTabキーを押す
; 期待: [fadeout time=""] が展開される


; ============================================
; テストエリア4: Live2D・動画（6個）
; ============================================

; [ ] live2d_new を入力してTabキーを押す
; 期待: [live2d_new name="" storage=""] が展開される


; [ ] live2d_show を入力してTabキーを押す
; 期待: [live2d_show name=""] が展開される


; [ ] live2d_motion を入力してTabキーを押す
; 期待: [live2d_motion name="" motion=""] が展開される


; [ ] movie を入力してTabキーを押す
; 期待: [movie storage="" loop="true|false"] が展開され、選択可能


; [ ] stop_movie を入力してTabキーを押す
; 期待: [stop_movie] が展開される


; ============================================
; テストエリア5: サウンド（10個）
; ============================================

; [ ] playbgm を入力してTabキーを押す
; 期待: [playbgm storage="" loop="true|false"] が展開され、選択可能


; [ ] stopbgm を入力してTabキーを押す
; 期待: [stopbgm] が展開される


; [ ] fadeoutbgm を入力してTabキーを押す
; 期待: [fadeoutbgm time=""] が展開される


; [ ] fadeinbgm を入力してTabキーを押す
; 期待: [fadeinbgm storage="" time=""] が展開される


; [ ] playse を入力してTabキーを押す
; 期待: [playse storage="" buf=""] が展開される


; [ ] stopse を入力してTabキーを押す
; 期待: [stopse buf=""] が展開される


; [ ] playvoice を入力してTabキーを押す
; 期待: [playvoice storage=""] が展開される


; [ ] stopvoice を入力してTabキーを押す
; 期待: [stopvoice] が展開される


; [ ] wait を入力してTabキーを押す
; 期待: [wait time=""] が展開される


; ============================================
; テストエリア6: UI要素（10個）
; ============================================

; [ ] link を入力してTabキーを押す
; 期待: [link storage="" target="*"]テキスト[endlink] が展開される


; [ ] glink を入力してTabキーを押す
; 期待: [glink storage="" target="*" text="" x="" y=""] が展開される


; [ ] button を入力してTabキーを押す
; 期待: [button name="" graphic="" storage="" target="*"] が展開される


; [ ] clickable を入力してTabキーを押す
; 期待: [clickable x="" y="" width="" height="" storage="" target="*"] が展開される


; [ ] role を入力してTabキーを押す
; 期待: [role_button name="" graphic=""] が展開される


; [ ] menu を入力してTabキーを押す
; 期待: [menu] が展開される


; [ ] dialog を入力してTabキーを押す
; 期待: [dialog text="" type=""] が展開される


; ============================================
; テストエリア7: テキスト制御（15個）
; ============================================

; [ ] l を入力してTabキーを押す
; 期待: [l] が展開される


; [ ] p を入力してTabキーを押す
; 期待: [p] が展開される


; [ ] cm を入力してTabキーを押す
; 期待: [cm] が展開される


; [ ] position を入力してTabキーを押す
; 期待: [position left="" top="" width="" height=""] が展開される


; [ ] font を入力してTabキーを押す
; 期待: [font size="" color=""] が展開される


; [ ] resetfont を入力してTabキーを押す
; 期待: [resetfont] が展開される


; [ ] ruby を入力してTabキーを押す
; 期待: [ruby text=""]ひらがな[endruby] が展開される


; [ ] delay を入力してTabキーを押す
; 期待: [delay speed=""] が展開される


; [ ] er を入力してTabキーを押す
; 期待: [er] が展開される


; ============================================
; テストエリア8: アニメーション（10個）
; ============================================

; [ ] anim を入力してTabキーを押す
; 期待: [anim layer="" left="" top="" time=""] が展開される


; [ ] wa を入力してTabキーを押す
; 期待: [wa] が展開される


; [ ] keyframe を入力してTabキーを押す
; 期待: [keyframe name=""]...[endkeyframe] が展開される


; [ ] kanim を入力してTabキーを押す
; 期待: [kanim layer="" keyframe="" time=""] が展開される


; [ ] stop_anim を入力してTabキーを押す
; 期待: [stop_anim layer=""] が展開される


; ============================================
; テストエリア9: 3D機能（10個）
; ============================================

; [ ] 3d_init を入力してTabキーを押す
; 期待: [3d_init bgcolor="" width="" height=""] が展開される


; [ ] 3d_model_new を入力してTabキーを押す
; 期待: [3d_model_new name="" storage=""] が展開される


; [ ] 3d_model_show を入力してTabキーを押す
; 期待: [3d_model_show name=""] が展開される


; [ ] 3d_model_hide を入力してTabキーを押す
; 期待: [3d_model_hide name=""] が展開される


; [ ] 3d_model_pos を入力してTabキーを押す
; 期待: [3d_model_pos name="" x="" y="" z=""] が展開される


; [ ] 3d_camera_pos を入力してTabキーを押す
; 期待: [3d_camera_pos x="" y="" z=""] が展開される


; [ ] 3d_light_new を入力してTabキーを押す
; 期待: [3d_light_new name="" type="" color=""] が展開される


; ============================================
; テストエリア10: システム（10個）
; ============================================

; [ ] save を入力してTabキーを押す
; 期待: [save] が展開される


; [ ] load を入力してTabキーを押す
; 期待: [load] が展開される


; [ ] title を入力してTabキーを押す
; 期待: [title name=""] が展開される


; [ ] autostart を入力してTabキーを押す
; 期待: [autostart] が展開される


; [ ] autostop を入力してTabキーを押す
; 期待: [autostop] が展開される


; [ ] skipstart を入力してTabキーを押す
; 期待: [skipstart] が展開される


; [ ] skipstop を入力してTabキーを押す
; 期待: [skipstop] が展開される


; [ ] web を入力してTabキーを押す
; 期待: [web url=""] が展開される


; ============================================
; テストエリア11: その他の機能（10個）
; ============================================

; [ ] html を入力してTabキーを押す
; 期待: [html]...[endhtml] が展開される


; [ ] fuki_start を入力してTabキーを押す
; 期待: [fuki_start top="" left=""] が展開される


; [ ] fuki_chara を入力してTabキーを押す
; 期待: [fuki_chara name=""] が展開される


; [ ] fuki_end を入力してTabキーを押す
; 期待: [fuki_end] が展開される


; [ ] localize を入力してTabキーを押す
; 期待: [localize lang=""] が展開される


; [ ] speak を入力してTabキーを押す
; 期待: [speak text="" lang=""] が展開される


; [ ] loadjs を入力してTabキーを押す
; 期待: [loadjs storage=""] が展開される


; [ ] loadcss を入力してTabキーを押す
; 期待: [loadcss file=""] が展開される


; [ ] trace を入力してTabキーを押す
; 期待: [trace exp=""] が展開される


; [ ] loadplugin を入力してTabキーを押す
; 期待: [loadplugin name=""] が展開される


; ============================================
; 複合テスト: スニペットを組み合わせる
; ============================================

; ここでは、実際のゲーム開発のように
; 複数のスニペットを組み合わせて使ってみます

; 例: キャラクターの登場シーンを作成
; 1. bg を入力して背景を設定
; 2. chara_new を入力してキャラクターを登録
; 3. chara_show を入力してキャラクターを表示
; 4. l を入力してクリック待ち
; 5. cm を入力してメッセージクリア

*test_scene


; 例: 選択肢シーンを作成
; 1. cm を入力してメッセージクリア
; 2. link を3回入力して選択肢を作成


; 例: 条件分岐シーンを作成
; 1. eval を入力して変数を設定
; 2. if を入力して条件分岐


; 例: アニメーションシーンを作成
; 1. image を入力して画像を配置
; 2. anim を入力してアニメーション
; 3. wa を入力してアニメーション待機


; ============================================
; テスト結果の記録
; ============================================

; 以下のチェックリストを使用して、テスト結果を記録してください

; [ ] すべてのスニペットが正しく展開される
; [ ] プレースホルダー間をTabで移動できる
; [ ] 選択肢（|区切り）が正しく表示される
; [ ] デフォルト値が正しく入力されている
; [ ] 説明文（description）が表示される
; [ ] スニペット展開後のインデントが正しい
; [ ] 複数行のスニペットが正しく展開される
; [ ] 日本語のスニペットが正しく動作する

; 問題があった場合は、以下に記録してください：
; 
; スニペット名:
; 問題内容:
; 期待される動作:
; 実際の動作:

; ============================================
; テスト完了
; ============================================

*test_complete
すべてのスニペットのテストが完了しました。[l][r]
お疲れ様でした！[p]

[s]

