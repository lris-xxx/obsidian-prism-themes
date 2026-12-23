<#
.SYNOPSIS
    一键应用指定主题到本机 Obsidian Prism 插件目录（覆盖前自动备份）。
.EXAMPLE
    .\apply.ps1 -Theme warm-blue
    .\apply.ps1 -Theme warm-blue -CssOnly
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Theme,

    [switch]$CssOnly,

    [string]$PluginDir = (Join-Path $env:USERPROFILE '.gemini\config\plugins\obsidian-prism')
)

$ErrorActionPreference = 'Stop'
$themeDir = Join-Path $PSScriptRoot (Join-Path 'themes' $Theme)

if (-not (Test-Path $themeDir)) {
    $available = Get-ChildItem (Join-Path $PSScriptRoot 'themes') -Directory -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Name
    throw "未找到主题 '$Theme'（路径：$themeDir）。可用主题：$($available -join ', ')"
}
if (-not (Test-Path $PluginDir)) {
    throw "未找到 Obsidian Prism 插件目录：$PluginDir"
}

$backupDir = Join-Path $PluginDir ("backups\theme-switch-" + (Get-Date -Format 'yyyyMMdd-HHmmss'))
New-Item -ItemType Directory -Path $backupDir -Force | Out-Null

$files = if ($CssOnly) { @('custom.css') } else { @('custom.css', 'config.json') }
foreach ($f in $files) {
    $src = Join-Path $themeDir $f
    $dst = Join-Path $PluginDir $f
    if (-not (Test-Path $src)) {
        Write-Warning "主题缺少文件，跳过：$src"
        continue
    }
    if (Test-Path $dst) {
        Copy-Item -Path $dst -Destination (Join-Path $backupDir $f) -Force
    }
    Copy-Item -Path $src -Destination $dst -Force
    Write-Host "已应用: $f -> $dst" -ForegroundColor Green
}

Write-Host "备份已保存至: $backupDir" -ForegroundColor DarkGray
Write-Host "提示: custom.css 约 120ms 自动热重载；如更新了 config.json，未立即生效时重载窗口即可。" -ForegroundColor Cyan
