# obsidian-prism-themes

用于管理 Antigravity 插件 Obsidian Prism 的个人自定义样式（`custom.css`）与配置（`config.json`），支持维护多套主题和版本历史。

> 本仓库仅保存个人配置文件，不包含插件本体、缓存、日志或任何凭据。

## 目录结构

```text
obsidian-prism-themes/
├── apply.ps1          # 一键应用指定主题（覆盖前自动备份到插件 backups/ 目录）
├── save.ps1           # 一键同步当前生效配置到指定主题目录
└── themes/
    ├── mist-blue/     # 极淡雾白 + 全局蓝强调 + 极淡雾蓝行内代码（当前推荐）
    │   ├── config.json
    │   └── custom.css
    ├── warm-blue/     # 暖白纸感 + 全局反重力蓝色系（柔和圆润）
    │   ├── config.json
    │   └── custom.css
    └── pine-slate/    # 极简清冷灰白 + 松石墨绿（Linear / Notion 锐利紧凑）
        ├── config.json
        └── custom.css
```

## 主题对比

### `mist-blue`（当前主力 · 清透雾白蓝）

- **浅色 / 深色**：极淡雾白 `#F8F9FB`（侧栏 `#F1F3F6`）+ 蓝 `#2563EB` ／ 深夜暖灰 `#1B1A18` + 蓝 `#669DF6`
- **行内代码**：极淡雾蓝底晕 `rgba(37, 99, 235, 0.025)` + 钢蓝墨色 `#2B4C7E`（无边框、`0.89em`，高密度代码不乱）
- **气泡与圆角**：仿侧边栏选中态渐变气泡（纯白 `#FFFFFF` / 深色 `#242320` + 右侧柔和蓝光径向渐变），柔和圆角（`soft`）
- **排版与状态栏**：`14.5px` / 行高 `1.68` / 宽度 `58rem`；智能额度 + `tok/s` + 缓存 + 上下文环，`bar` 进度条、独立速率小窗、`85%` 自动压缩守护

### `warm-blue`（暖白纸感保留版）

- **浅色 / 深色**：暖白纸感 `#FAF9F5`（侧栏 `#F3F1EA`）+ 蓝 `#2563EB` ／ 深夜暖灰 `#1B1A18` + 蓝 `#669DF6`
- **排版与空间**：`14.5px` / 行高 `1.68` / 宽度 `58rem`（928px）
- **气泡与圆角**：仿侧边栏选中态渐变气泡（纯白 `#FFFFFF` / 深色 `#242320` + 右侧柔和蓝光径向渐变），柔和圆角（`soft`）
- **状态栏**：智能额度 + `tok/s` + 缓存 + 上下文环，扁平进度条（`bar`）、独立速率小窗、`85%` 自动压缩守护

### `pine-slate`（高效办公向）

- **浅色 / 深色**：清冷灰白 `#F6F7F8` + 松石墨绿 `#0F766E` ／ 冷岩炭黑 `#0F1215` + 青翠 `#2DD4BF`
- **排版与空间**：`14px` / 行高 `1.6` / 宽度 `62rem`（992px），更高信息密度
- **气泡与圆角**：清冷薄荷灰气泡（`#ECF5F4` / `#122625`）+ 极细边，锐利微圆角（`sharp`：`4px / 6px / 10px`）
- **工具栏与卡片**：发丝边平卡、零冗余阴影，模型胶囊与 `+` 按钮悬停轻染薄荷绿

## 使用方式（Windows PowerShell）

### 应用主题

```powershell
.\apply.ps1 -Theme warm-blue
```

仅应用样式（不覆盖 `config.json`）：

```powershell
.\apply.ps1 -Theme warm-blue -CssOnly
```

> `custom.css` 保存后约 120 ms 自动热重载；如更新了 `config.json` 未立即生效，重载一次窗口即可。

### 新增或更新主题版本

```powershell
# 把当前生效配置保存到新主题（或更新现有主题）
.\save.ps1 -Theme my-new-style

# 检查变更并提交
git status
git diff
git add .
git commit -m "feat: add my-new-style theme"
git push
```

## 多版本管理建议

- **按风格区分**：在 `themes/<theme-name>/` 下各自维护一套 `custom.css` + `config.json`。
- **按迭代打标签**：定稿后可用 `git tag v1.0.0; git push --tags` 固定快照，方便随时回退。
