# obsidian-prism-themes

用于管理 Antigravity 插件 Obsidian Prism 的个人自定义样式（`custom.css`）与配置（`config.json`），支持维护多套主题和版本历史。

> 本仓库仅保存个人配置文件，不包含插件本体、缓存、日志或任何凭据。

## 目录结构

```text
obsidian-prism-themes/
├── apply.ps1          # 一键应用指定主题（覆盖前自动备份到插件 backups/ 目录）
├── save.ps1           # 一键同步当前生效配置到指定主题目录
└── themes/
    └── warm-blue/     # 暖白纸感 + 全局反重力蓝色系（当前默认）
        ├── config.json
        └── custom.css
```

## 当前主题：`warm-blue`

- **浅色模式**：暖白背景 `#FAF9F5` + 高对比碳黑字 `#141413` + 统一蓝色强调色 `#2563EB`
- **深色模式**：深夜暖灰 `#1B1A18` + 米白字 `#ECEAE4` + 蓝色强调色 `#669DF6`（与浅色样式对称）
- **细节调优**：
  - Windows 原生无衬线字体（`Segoe UI` + `Microsoft YaHei UI`）与 `JetBrains Mono` 等宽代码字体
  - 对话区最大宽度 `58rem`（928px）
  - 统一新会话/历史会话输入框光标、交互式选项选中色、引用块竖条与选中文字高亮为蓝色系
  - 纯净浅蓝紧凑用户消息气泡（浅色 `#E8F1FF` / 深色 `#1C2738`，无棱镜彩边，`6px 12px` 内边距）
  - 模型胶囊与 `+` 按钮平时淡灰白 `#F4F5F7`，悬停/展开轻染浅蓝 `#EBF2FE`
  - 配额卡片按模型池区分颜色：Gemini 蓝 / Claude 暖橙 / 其他青绿
  - 状态栏：保留智能额度 + `tok/s` + 缓存 + 上下文环，开启扁平进度条（`bar`）、独立速率小窗与 `85%` 自动压缩守护（`contextGuard`）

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
