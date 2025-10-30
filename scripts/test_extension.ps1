# ============================================
# TyranoScript Language Support
# 拡張機能テストスクリプト (PowerShell)
# ============================================

param(
    [switch]$Install,
    [switch]$Uninstall,
    [switch]$Test,
    [switch]$Package,
    [switch]$All
)

$ErrorActionPreference = "Stop"

# カラー出力関数
function Write-ColorOutput($ForegroundColor, $Message) {
    $fc = $host.UI.RawUI.ForegroundColor
    $host.UI.RawUI.ForegroundColor = $ForegroundColor
    Write-Output $Message
    $host.UI.RawUI.ForegroundColor = $fc
}

function Write-Success($Message) {
    Write-ColorOutput Green "✓ $Message"
}

function Write-Error-Custom($Message) {
    Write-ColorOutput Red "✗ $Message"
}

function Write-Info($Message) {
    Write-ColorOutput Cyan "ℹ $Message"
}

function Write-Warning-Custom($Message) {
    Write-ColorOutput Yellow "⚠ $Message"
}

# ヘッダー表示
function Show-Header {
    Write-Host ""
    Write-ColorOutput Magenta "================================================"
    Write-ColorOutput Magenta "  TyranoScript Language Support - Test Script  "
    Write-ColorOutput Magenta "================================================"
    Write-Host ""
}

# 拡張機能のインストール
function Install-Extension {
    Write-Info "拡張機能をインストールしています..."
    
    $projectDir = Get-Location
    $extensionDir = "$env:USERPROFILE\.vscode\extensions\tyranoscript-language-support"
    
    # 既存のシンボリックリンクまたはディレクトリを削除
    if (Test-Path $extensionDir) {
        Write-Info "既存の拡張機能を削除しています..."
        Remove-Item -Path $extensionDir -Recurse -Force
    }
    
    # シンボリックリンクを作成（管理者権限が必要）
    try {
        New-Item -ItemType SymbolicLink -Path $extensionDir -Target $projectDir -ErrorAction Stop | Out-Null
        Write-Success "シンボリックリンクを作成しました: $extensionDir"
    }
    catch {
        Write-Warning-Custom "シンボリックリンクの作成に失敗しました（管理者権限が必要です）"
        Write-Info "代わりにディレクトリをコピーします..."
        
        # ディレクトリをコピー
        Copy-Item -Path $projectDir -Destination $extensionDir -Recurse -Force
        Write-Success "拡張機能をコピーしました: $extensionDir"
    }
    
    Write-Success "インストールが完了しました"
    Write-Info "VSCode/Cursorを再起動してください"
}

# 拡張機能のアンインストール
function Uninstall-Extension {
    Write-Info "拡張機能をアンインストールしています..."
    
    $extensionDir = "$env:USERPROFILE\.vscode\extensions\tyranoscript-language-support"
    
    if (Test-Path $extensionDir) {
        Remove-Item -Path $extensionDir -Recurse -Force
        Write-Success "拡張機能を削除しました"
    }
    else {
        Write-Warning-Custom "拡張機能が見つかりません"
    }
}

# ファイル構造のチェック
function Test-FileStructure {
    Write-Info "ファイル構造をチェックしています..."
    
    $requiredFiles = @(
        "package.json",
        "README.md",
        "LICENSE",
        "syntaxes/tyranoscript.tmLanguage.json",
        "snippets/tyranoscript.json",
        "language-configuration.json"
    )
    
    $allFilesExist = $true
    
    foreach ($file in $requiredFiles) {
        if (Test-Path $file) {
            Write-Success "$file が存在します"
        }
        else {
            Write-Error-Custom "$file が見つかりません"
            $allFilesExist = $false
        }
    }
    
    return $allFilesExist
}

# package.jsonの検証
function Test-PackageJson {
    Write-Info "package.json を検証しています..."
    
    if (-not (Test-Path "package.json")) {
        Write-Error-Custom "package.json が見つかりません"
        return $false
    }
    
    try {
        $packageJson = Get-Content "package.json" -Raw | ConvertFrom-Json
        
        # 必須フィールドのチェック
        $requiredFields = @("name", "version", "publisher", "engines", "contributes")
        $allFieldsExist = $true
        
        foreach ($field in $requiredFields) {
            if ($packageJson.PSObject.Properties.Name -contains $field) {
                Write-Success "フィールド '$field' が存在します"
            }
            else {
                Write-Error-Custom "フィールド '$field' が見つかりません"
                $allFieldsExist = $false
            }
        }
        
        # バージョンの表示
        Write-Info "バージョン: $($packageJson.version)"
        
        return $allFieldsExist
    }
    catch {
        Write-Error-Custom "package.json のパースに失敗しました: $_"
        return $false
    }
}

# シンタックスファイルの検証
function Test-SyntaxFile {
    Write-Info "シンタックスファイルを検証しています..."
    
    $syntaxFile = "syntaxes/tyranoscript.tmLanguage.json"
    
    if (-not (Test-Path $syntaxFile)) {
        Write-Error-Custom "$syntaxFile が見つかりません"
        return $false
    }
    
    try {
        $syntax = Get-Content $syntaxFile -Raw | ConvertFrom-Json
        
        # 必須フィールドのチェック
        if ($syntax.scopeName -eq "source.tyranoscript") {
            Write-Success "scopeName が正しく設定されています"
        }
        else {
            Write-Error-Custom "scopeName が正しくありません"
            return $false
        }
        
        if ($syntax.patterns) {
            Write-Success "パターンが定義されています（$($syntax.patterns.Count) 個）"
        }
        else {
            Write-Error-Custom "パターンが定義されていません"
            return $false
        }
        
        return $true
    }
    catch {
        Write-Error-Custom "シンタックスファイルのパースに失敗しました: $_"
        return $false
    }
}

# スニペットファイルの検証
function Test-SnippetFile {
    Write-Info "スニペットファイルを検証しています..."
    
    $snippetFile = "snippets/tyranoscript.json"
    
    if (-not (Test-Path $snippetFile)) {
        Write-Error-Custom "$snippetFile が見つかりません"
        return $false
    }
    
    try {
        $snippets = Get-Content $snippetFile -Raw | ConvertFrom-Json
        
        $snippetCount = ($snippets.PSObject.Properties | Measure-Object).Count
        Write-Success "スニペットが定義されています（$snippetCount 個）"
        
        # いくつかのスニペットをチェック
        $sampleSnippets = @("label", "jump", "if", "chara_show", "bg")
        foreach ($snippet in $sampleSnippets) {
            if ($snippets.PSObject.Properties.Name -contains $snippet) {
                Write-Success "スニペット '$snippet' が存在します"
            }
            else {
                Write-Warning-Custom "スニペット '$snippet' が見つかりません"
            }
        }
        
        return $true
    }
    catch {
        Write-Error-Custom "スニペットファイルのパースに失敗しました: $_"
        return $false
    }
}

# サンプルファイルのチェック
function Test-ExampleFiles {
    Write-Info "サンプルファイルをチェックしています..."
    
    $exampleFiles = @(
        "examples/sample.ks",
        "examples/test_comprehensive.ks",
        "examples/test_visual_highlight.ks",
        "examples/test_snippets.ks"
    )
    
    $allFilesExist = $true
    
    foreach ($file in $exampleFiles) {
        if (Test-Path $file) {
            $lines = (Get-Content $file | Measure-Object -Line).Lines
            Write-Success "$file が存在します（$lines 行）"
        }
        else {
            Write-Warning-Custom "$file が見つかりません"
            $allFilesExist = $false
        }
    }
    
    return $allFilesExist
}

# VSCode/Cursorの検出
function Test-VSCodeInstallation {
    Write-Info "VSCode/Cursorの検出..."
    
    $vscodeInstalled = $false
    $cursorInstalled = $false
    
    # VSCode
    if (Get-Command code -ErrorAction SilentlyContinue) {
        Write-Success "VSCode が検出されました"
        $vscodeInstalled = $true
        
        try {
            $vscodeVersion = & code --version 2>&1 | Select-Object -First 1
            Write-Info "バージョン: $vscodeVersion"
        }
        catch {
            Write-Warning-Custom "バージョン情報の取得に失敗しました"
        }
    }
    else {
        Write-Warning-Custom "VSCode が見つかりません"
    }
    
    # Cursor
    if (Get-Command cursor -ErrorAction SilentlyContinue) {
        Write-Success "Cursor が検出されました"
        $cursorInstalled = $true
    }
    else {
        Write-Warning-Custom "Cursor が見つかりません"
    }
    
    return ($vscodeInstalled -or $cursorInstalled)
}

# 拡張機能のパッケージ化
function New-ExtensionPackage {
    Write-Info "拡張機能をパッケージ化しています..."
    
    # vsceがインストールされているかチェック
    if (-not (Get-Command vsce -ErrorAction SilentlyContinue)) {
        Write-Error-Custom "vsce がインストールされていません"
        Write-Info "インストールするには: npm install -g @vscode/vsce"
        return $false
    }
    
    try {
        & vsce package
        
        $vsixFiles = Get-ChildItem -Filter "*.vsix" | Sort-Object LastWriteTime -Descending
        if ($vsixFiles.Count -gt 0) {
            Write-Success "パッケージが作成されました: $($vsixFiles[0].Name)"
            return $true
        }
        else {
            Write-Error-Custom "パッケージの作成に失敗しました"
            return $false
        }
    }
    catch {
        Write-Error-Custom "パッケージ化に失敗しました: $_"
        return $false
    }
}

# 全体のテスト実行
function Invoke-AllTests {
    Write-Info "全体のテストを実行しています..."
    Write-Host ""
    
    $results = @{
        "ファイル構造" = Test-FileStructure
        "package.json" = Test-PackageJson
        "シンタックスファイル" = Test-SyntaxFile
        "スニペットファイル" = Test-SnippetFile
        "サンプルファイル" = Test-ExampleFiles
        "VSCode/Cursor検出" = Test-VSCodeInstallation
    }
    
    Write-Host ""
    Write-ColorOutput Magenta "================================================"
    Write-ColorOutput Magenta "  テスト結果サマリー"
    Write-ColorOutput Magenta "================================================"
    Write-Host ""
    
    $passCount = 0
    $totalCount = $results.Count
    
    foreach ($test in $results.GetEnumerator()) {
        if ($test.Value) {
            Write-Success "$($test.Key): 合格"
            $passCount++
        }
        else {
            Write-Error-Custom "$($test.Key): 不合格"
        }
    }
    
    Write-Host ""
    Write-Info "合格: $passCount / $totalCount"
    
    if ($passCount -eq $totalCount) {
        Write-Success "すべてのテストに合格しました！"
        return $true
    }
    else {
        Write-Warning-Custom "いくつかのテストが失敗しました"
        return $false
    }
}

# ヘルプ表示
function Show-Help {
    Write-Host @"

使用方法:
  .\test_extension.ps1 [-Install] [-Uninstall] [-Test] [-Package] [-All]

オプション:
  -Install      拡張機能をインストール（シンボリックリンクまたはコピー）
  -Uninstall    拡張機能をアンインストール
  -Test         各種テストを実行
  -Package      拡張機能をパッケージ化（.vsixファイル作成）
  -All          テストとインストールを実行

例:
  .\test_extension.ps1 -Test
  .\test_extension.ps1 -Install
  .\test_extension.ps1 -All
  .\test_extension.ps1 -Package

"@
}

# メイン処理
Show-Header

if ($All) {
    Write-Info "すべての操作を実行します..."
    Write-Host ""
    
    if (Invoke-AllTests) {
        Write-Host ""
        Install-Extension
    }
    else {
        Write-Warning-Custom "テストが失敗したため、インストールをスキップします"
    }
}
elseif ($Install) {
    Install-Extension
}
elseif ($Uninstall) {
    Uninstall-Extension
}
elseif ($Test) {
    Invoke-AllTests
}
elseif ($Package) {
    New-ExtensionPackage
}
else {
    Show-Help
}

Write-Host ""
Write-ColorOutput Magenta "================================================"
Write-Host ""

