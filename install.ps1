# TyranoScript Language Support インストールスクリプト
# Windows用 (PowerShell)

$ErrorActionPreference = "Stop"

Write-Host "======================================"
Write-Host "TyranoScript Language Support"
Write-Host "インストールスクリプト"
Write-Host "======================================"
Write-Host ""

# カレントディレクトリを取得
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ExtensionName = "tyranoscript-language-support"

# インストール先を選択
Write-Host "インストール先を選択してください："
Write-Host "1) Cursor"
Write-Host "2) VSCode"
Write-Host "3) 両方"
$choice = Read-Host "選択 (1/2/3)"

$installToCursor = $false
$installToVSCode = $false

switch ($choice) {
    "1" {
        $installToCursor = $true
    }
    "2" {
        $installToVSCode = $true
    }
    "3" {
        $installToCursor = $true
        $installToVSCode = $true
    }
    default {
        Write-Host "無効な選択です。終了します。"
        exit 1
    }
}

# Cursorにインストール
if ($installToCursor) {
    $CursorExtDir = "$env:USERPROFILE\.cursor\extensions"
    
    if (-not (Test-Path $CursorExtDir)) {
        Write-Host "Cursorの拡張機能フォルダが見つかりません: $CursorExtDir"
        Write-Host "Cursorがインストールされているか確認してください。"
    } else {
        $TargetDir = Join-Path $CursorExtDir $ExtensionName
        
        # 既存のインストールを確認
        if (Test-Path $TargetDir) {
            Write-Host ""
            Write-Host "既存のインストールが見つかりました。"
            $overwrite = Read-Host "上書きしますか？ (y/n)"
            if ($overwrite -ne "y" -and $overwrite -ne "Y") {
                Write-Host "Cursorへのインストールをスキップします。"
                $installToCursor = $false
            } else {
                Remove-Item -Recurse -Force $TargetDir
            }
        }
        
        if ($installToCursor) {
            Write-Host ""
            Write-Host "Cursorにインストール中..."
            
            if (-not (Test-Path $CursorExtDir)) {
                New-Item -ItemType Directory -Path $CursorExtDir | Out-Null
            }
            
            Copy-Item -Recurse -Force $ScriptDir $TargetDir
            
            # install.ps1とinstall.shは削除
            Remove-Item -Force "$TargetDir\install.ps1" -ErrorAction SilentlyContinue
            Remove-Item -Force "$TargetDir\install.sh" -ErrorAction SilentlyContinue
            
            Write-Host "✓ Cursorへのインストールが完了しました。"
        }
    }
}

# VSCodeにインストール
if ($installToVSCode) {
    $VSCodeExtDir = "$env:USERPROFILE\.vscode\extensions"
    
    if (-not (Test-Path $VSCodeExtDir)) {
        Write-Host "VSCodeの拡張機能フォルダが見つかりません: $VSCodeExtDir"
        Write-Host "VSCodeがインストールされているか確認してください。"
    } else {
        $TargetDir = Join-Path $VSCodeExtDir $ExtensionName
        
        # 既存のインストールを確認
        if (Test-Path $TargetDir) {
            Write-Host ""
            Write-Host "既存のインストールが見つかりました。"
            $overwrite = Read-Host "上書きしますか？ (y/n)"
            if ($overwrite -ne "y" -and $overwrite -ne "Y") {
                Write-Host "VSCodeへのインストールをスキップします。"
                $installToVSCode = $false
            } else {
                Remove-Item -Recurse -Force $TargetDir
            }
        }
        
        if ($installToVSCode) {
            Write-Host ""
            Write-Host "VSCodeにインストール中..."
            
            if (-not (Test-Path $VSCodeExtDir)) {
                New-Item -ItemType Directory -Path $VSCodeExtDir | Out-Null
            }
            
            Copy-Item -Recurse -Force $ScriptDir $TargetDir
            
            # install.ps1とinstall.shは削除
            Remove-Item -Force "$TargetDir\install.ps1" -ErrorAction SilentlyContinue
            Remove-Item -Force "$TargetDir\install.sh" -ErrorAction SilentlyContinue
            
            Write-Host "✓ VSCodeへのインストールが完了しました。"
        }
    }
}

Write-Host ""
Write-Host "======================================"
Write-Host "インストールが完了しました！"
Write-Host "======================================"
Write-Host ""
Write-Host "次のステップ："
Write-Host "1. Cursor/VSCodeを再起動してください"
Write-Host "2. .ksファイルを開いてシンタックスハイライトを確認してください"
Write-Host "3. スニペットを試してみてください（例: 'label' + Tab）"
Write-Host ""
Write-Host "サンプルファイル: examples\sample.ks"
Write-Host "詳細なドキュメント: README.md, INSTALL.md"
Write-Host ""

Read-Host "Enterキーを押して終了..."

