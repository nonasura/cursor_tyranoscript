#!/bin/bash

# TyranoScript Language Support インストールスクリプト
# macOS / Linux用

set -e

echo "======================================"
echo "TyranoScript Language Support"
echo "インストールスクリプト"
echo "======================================"
echo ""

# カレントディレクトリを取得
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
EXTENSION_NAME="tyranoscript-language-support"

# インストール先を選択
echo "インストール先を選択してください："
echo "1) Cursor"
echo "2) VSCode"
echo "3) 両方"
read -p "選択 (1/2/3): " choice

install_to_cursor=false
install_to_vscode=false

case $choice in
    1)
        install_to_cursor=true
        ;;
    2)
        install_to_vscode=true
        ;;
    3)
        install_to_cursor=true
        install_to_vscode=true
        ;;
    *)
        echo "無効な選択です。終了します。"
        exit 1
        ;;
esac

# Cursorにインストール
if [ "$install_to_cursor" = true ]; then
    CURSOR_EXT_DIR="$HOME/.cursor/extensions"
    
    if [ ! -d "$CURSOR_EXT_DIR" ]; then
        echo "Cursorの拡張機能フォルダが見つかりません: $CURSOR_EXT_DIR"
        echo "Cursorがインストールされているか確認してください。"
    else
        TARGET_DIR="$CURSOR_EXT_DIR/$EXTENSION_NAME"
        
        # 既存のインストールを確認
        if [ -d "$TARGET_DIR" ]; then
            echo ""
            echo "既存のインストールが見つかりました。"
            read -p "上書きしますか？ (y/n): " overwrite
            if [ "$overwrite" != "y" ] && [ "$overwrite" != "Y" ]; then
                echo "Cursorへのインストールをスキップします。"
                install_to_cursor=false
            else
                rm -rf "$TARGET_DIR"
            fi
        fi
        
        if [ "$install_to_cursor" = true ]; then
            echo ""
            echo "Cursorにインストール中..."
            mkdir -p "$CURSOR_EXT_DIR"
            cp -r "$SCRIPT_DIR" "$TARGET_DIR"
            
            # install.shは削除
            rm -f "$TARGET_DIR/install.sh"
            rm -f "$TARGET_DIR/install.ps1"
            
            echo "✓ Cursorへのインストールが完了しました。"
        fi
    fi
fi

# VSCodeにインストール
if [ "$install_to_vscode" = true ]; then
    VSCODE_EXT_DIR="$HOME/.vscode/extensions"
    
    if [ ! -d "$VSCODE_EXT_DIR" ]; then
        echo "VSCodeの拡張機能フォルダが見つかりません: $VSCODE_EXT_DIR"
        echo "VSCodeがインストールされているか確認してください。"
    else
        TARGET_DIR="$VSCODE_EXT_DIR/$EXTENSION_NAME"
        
        # 既存のインストールを確認
        if [ -d "$TARGET_DIR" ]; then
            echo ""
            echo "既存のインストールが見つかりました。"
            read -p "上書きしますか？ (y/n): " overwrite
            if [ "$overwrite" != "y" ] && [ "$overwrite" != "Y" ]; then
                echo "VSCodeへのインストールをスキップします。"
                install_to_vscode=false
            else
                rm -rf "$TARGET_DIR"
            fi
        fi
        
        if [ "$install_to_vscode" = true ]; then
            echo ""
            echo "VSCodeにインストール中..."
            mkdir -p "$VSCODE_EXT_DIR"
            cp -r "$SCRIPT_DIR" "$TARGET_DIR"
            
            # install.shは削除
            rm -f "$TARGET_DIR/install.sh"
            rm -f "$TARGET_DIR/install.ps1"
            
            echo "✓ VSCodeへのインストールが完了しました。"
        fi
    fi
fi

echo ""
echo "======================================"
echo "インストールが完了しました！"
echo "======================================"
echo ""
echo "次のステップ："
echo "1. Cursor/VSCodeを再起動してください"
echo "2. .ksファイルを開いてシンタックスハイライトを確認してください"
echo "3. スニペットを試してみてください（例: 'label' + Tab）"
echo ""
echo "サンプルファイル: examples/sample.ks"
echo "詳細なドキュメント: README.md, INSTALL.md"
echo ""

