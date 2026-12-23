<#
.SYNOPSIS
    一键将本机当前生效的 Obsidian Prism 配置同步保存到指定主题目录。
.EXAMPLE
    .\save.ps1 -Theme warm-blue
    .\save.ps1 -Theme claude-classic
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Theme,

    [string]$PluginDir = (Join-Path $env:USERPROFILE '.gemini\config\plugins\obsidian-prism')
)

$ErrorActionPreference = 'Stop'
if (-not (Test-Path $PluginDir)) {
    throw "未找到 Obsidian Prism 插件目录：$PluginDir"
}

$themeDir = Join-Path $PSScriptRoot (Join-Path 'themes' $Theme)
if (-not (Test-Path $themeDir)) {
    New-Item -ItemType Directory -Path $themeDir -Force | Out-Null
}

foreach ($f in @('custom.css', 'config.json')) {
    $src = Join-Path $PluginDir $f
    $dst = Join-Path $themeDir $f
    if (-not (Test-Path $src)) {
        Write-Warning "插件目录缺少文件，跳过：$src"
        continue
    }
    Copy-Item -Path $src -Destination $dst -Force
    Write-Host "已保存: $src -> $dst" -ForegroundColor Green
}

Write-Host "接下来可在仓库根目录执行 git status / git diff / git commit 归档版本。" -ForegroundColor Cyan
