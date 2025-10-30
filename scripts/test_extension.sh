#!/bin/bash

# ============================================
# TyranoScript Language Support
# 拡張機能テストスクリプト (Bash)
# ============================================

set -e

# カラー定義
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m' # No Color

# ヘルプメッセージ
show_help() {
    echo ""
    echo "使用方法:"
    echo "  $0 [install|uninstall|test|package|all]"
    echo ""
    echo "コマンド:"
    echo "  install      拡張機能をインストール（シンボリックリンクまたはコピー）"
    echo "  uninstall    拡張機能をアンインストール"
    echo "  test         各種テストを実行"
    echo "  package      拡張機能をパッケージ化（.vsixファイル作成）"
    echo "  all          テストとインストールを実行"
    echo ""
    echo "例:"
    echo "  $0 test"
    echo "  $0 install"
    echo "  $0 all"
    echo "  $0 package"
    echo ""
}

# ヘッダー表示
show_header() {
    echo ""
    echo -e "${MAGENTA}================================================${NC}"
    echo -e "${MAGENTA}  TyranoScript Language Support - Test Script  ${NC}"
    echo -e "${MAGENTA}================================================${NC}"
    echo ""
}

# 成功メッセージ
log_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

# エラーメッセージ
log_error() {
    echo -e "${RED}✗ $1${NC}"
}

# 情報メッセージ
log_info() {
    echo -e "${CYAN}ℹ $1${NC}"
}

# 警告メッセージ
log_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

# 拡張機能のインストール
install_extension() {
    log_info "拡張機能をインストールしています..."
    
    local project_dir="$(pwd)"
    local extension_dir="$HOME/.vscode/extensions/tyranoscript-language-support"
    
    # 既存のシンボリックリンクまたはディレクトリを削除
    if [ -e "$extension_dir" ]; then
        log_info "既存の拡張機能を削除しています..."
        rm -rf "$extension_dir"
    fi
    
    # シンボリックリンクを作成
    if ln -s "$project_dir" "$extension_dir" 2>/dev/null; then
        log_success "シンボリックリンクを作成しました: $extension_dir"
    else
        log_warning "シンボリックリンクの作成に失敗しました"
        log_info "代わりにディレクトリをコピーします..."
        
        # ディレクトリをコピー
        cp -r "$project_dir" "$extension_dir"
        log_success "拡張機能をコピーしました: $extension_dir"
    fi
    
    log_success "インストールが完了しました"
    log_info "VSCode/Cursorを再起動してください"
}

# 拡張機能のアンインストール
uninstall_extension() {
    log_info "拡張機能をアンインストールしています..."
    
    local extension_dir="$HOME/.vscode/extensions/tyranoscript-language-support"
    
    if [ -e "$extension_dir" ]; then
        rm -rf "$extension_dir"
        log_success "拡張機能を削除しました"
    else
        log_warning "拡張機能が見つかりません"
    fi
}

# ファイル構造のチェック
test_file_structure() {
    log_info "ファイル構造をチェックしています..."
    
    local files=(
        "package.json"
        "README.md"
        "LICENSE"
        "syntaxes/tyranoscript.tmLanguage.json"
        "snippets/tyranoscript.json"
        "language-configuration.json"
    )
    
    local all_files_exist=true
    
    for file in "${files[@]}"; do
        if [ -f "$file" ]; then
            log_success "$file が存在します"
        else
            log_error "$file が見つかりません"
            all_files_exist=false
        fi
    done
    
    return $([[ "$all_files_exist" == true ]] && echo 0 || echo 1)
}

# package.jsonの検証
test_package_json() {
    log_info "package.json を検証しています..."
    
    if [ ! -f "package.json" ]; then
        log_error "package.json が見つかりません"
        return 1
    fi
    
    # jqがインストールされているかチェック
    if ! command -v jq &> /dev/null; then
        log_warning "jq がインストールされていません（詳細なチェックをスキップ）"
        return 0
    fi
    
    # 必須フィールドのチェック
    local fields=("name" "version" "publisher" "engines" "contributes")
    local all_fields_exist=true
    
    for field in "${fields[@]}"; do
        if jq -e ".$field" package.json > /dev/null 2>&1; then
            log_success "フィールド '$field' が存在します"
        else
            log_error "フィールド '$field' が見つかりません"
            all_fields_exist=false
        fi
    done
    
    # バージョンの表示
    local version=$(jq -r '.version' package.json)
    log_info "バージョン: $version"
    
    return $([[ "$all_fields_exist" == true ]] && echo 0 || echo 1)
}

# シンタックスファイルの検証
test_syntax_file() {
    log_info "シンタックスファイルを検証しています..."
    
    local syntax_file="syntaxes/tyranoscript.tmLanguage.json"
    
    if [ ! -f "$syntax_file" ]; then
        log_error "$syntax_file が見つかりません"
        return 1
    fi
    
    # jqがインストールされているかチェック
    if ! command -v jq &> /dev/null; then
        log_warning "jq がインストールされていません（詳細なチェックをスキップ）"
        return 0
    fi
    
    # scopeNameのチェック
    local scope_name=$(jq -r '.scopeName' "$syntax_file")
    if [ "$scope_name" == "source.tyranoscript" ]; then
        log_success "scopeName が正しく設定されています"
    else
        log_error "scopeName が正しくありません"
        return 1
    fi
    
    # パターンのチェック
    local pattern_count=$(jq '.patterns | length' "$syntax_file")
    if [ "$pattern_count" -gt 0 ]; then
        log_success "パターンが定義されています（$pattern_count 個）"
    else
        log_error "パターンが定義されていません"
        return 1
    fi
    
    return 0
}

# スニペットファイルの検証
test_snippet_file() {
    log_info "スニペットファイルを検証しています..."
    
    local snippet_file="snippets/tyranoscript.json"
    
    if [ ! -f "$snippet_file" ]; then
        log_error "$snippet_file が見つかりません"
        return 1
    fi
    
    # jqがインストールされているかチェック
    if ! command -v jq &> /dev/null; then
        log_warning "jq がインストールされていません（詳細なチェックをスキップ）"
        return 0
    fi
    
    # スニペット数のカウント
    local snippet_count=$(jq 'keys | length' "$snippet_file")
    log_success "スニペットが定義されています（$snippet_count 個）"
    
    # いくつかのスニペットをチェック
    local sample_snippets=("label" "jump" "if" "chara_show" "bg")
    for snippet in "${sample_snippets[@]}"; do
        if jq -e ".[\"$snippet\"]" "$snippet_file" > /dev/null 2>&1; then
            log_success "スニペット '$snippet' が存在します"
        else
            log_warning "スニペット '$snippet' が見つかりません"
        fi
    done
    
    return 0
}

# サンプルファイルのチェック
test_example_files() {
    log_info "サンプルファイルをチェックしています..."
    
    local files=(
        "examples/sample.ks"
        "examples/test_comprehensive.ks"
        "examples/test_visual_highlight.ks"
        "examples/test_snippets.ks"
    )
    
    local all_files_exist=true
    
    for file in "${files[@]}"; do
        if [ -f "$file" ]; then
            local lines=$(wc -l < "$file")
            log_success "$file が存在します（$lines 行）"
        else
            log_warning "$file が見つかりません"
            all_files_exist=false
        fi
    done
    
    return $([[ "$all_files_exist" == true ]] && echo 0 || echo 1)
}

# VSCode/Cursorの検出
test_vscode_installation() {
    log_info "VSCode/Cursorの検出..."
    
    local vscode_installed=false
    local cursor_installed=false
    
    # VSCode
    if command -v code &> /dev/null; then
        log_success "VSCode が検出されました"
        vscode_installed=true
        
        local version=$(code --version 2>&1 | head -n 1)
        log_info "バージョン: $version"
    else
        log_warning "VSCode が見つかりません"
    fi
    
    # Cursor
    if command -v cursor &> /dev/null; then
        log_success "Cursor が検出されました"
        cursor_installed=true
    else
        log_warning "Cursor が見つかりません"
    fi
    
    return $([[ "$vscode_installed" == true || "$cursor_installed" == true ]] && echo 0 || echo 1)
}

# 拡張機能のパッケージ化
package_extension() {
    log_info "拡張機能をパッケージ化しています..."
    
    # vsceがインストールされているかチェック
    if ! command -v vsce &> /dev/null; then
        log_error "vsce がインストールされていません"
        log_info "インストールするには: npm install -g @vscode/vsce"
        return 1
    fi
    
    if vsce package; then
        local vsix_file=$(ls -t *.vsix 2>/dev/null | head -n 1)
        if [ -n "$vsix_file" ]; then
            log_success "パッケージが作成されました: $vsix_file"
            return 0
        else
            log_error "パッケージの作成に失敗しました"
            return 1
        fi
    else
        log_error "パッケージ化に失敗しました"
        return 1
    fi
}

# 全体のテスト実行
run_all_tests() {
    log_info "全体のテストを実行しています..."
    echo ""
    
    local pass_count=0
    local total_count=6
    
    # テストの実行
    test_file_structure && ((pass_count++)) || true
    test_package_json && ((pass_count++)) || true
    test_syntax_file && ((pass_count++)) || true
    test_snippet_file && ((pass_count++)) || true
    test_example_files && ((pass_count++)) || true
    test_vscode_installation && ((pass_count++)) || true
    
    echo ""
    echo -e "${MAGENTA}================================================${NC}"
    echo -e "${MAGENTA}  テスト結果サマリー${NC}"
    echo -e "${MAGENTA}================================================${NC}"
    echo ""
    
    log_info "合格: $pass_count / $total_count"
    
    if [ "$pass_count" -eq "$total_count" ]; then
        log_success "すべてのテストに合格しました！"
        return 0
    else
        log_warning "いくつかのテストが失敗しました"
        return 1
    fi
}

# メイン処理
show_header

case "${1:-}" in
    install)
        install_extension
        ;;
    uninstall)
        uninstall_extension
        ;;
    test)
        run_all_tests
        ;;
    package)
        package_extension
        ;;
    all)
        log_info "すべての操作を実行します..."
        echo ""
        
        if run_all_tests; then
            echo ""
            install_extension
        else
            log_warning "テストが失敗したため、インストールをスキップします"
        fi
        ;;
    *)
        show_help
        exit 1
        ;;
esac

echo ""
echo -e "${MAGENTA}================================================${NC}"
echo ""

exit 0

