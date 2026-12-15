# 苗屿（MiaoIsle）

一款纯原生 **macOS** 极简刘海栏 AI 助手状态岛，默认以 **高调常驻的「苗苗」4 态手绘 Q 版人像** 与 **7 组 4 帧专属互动小剧场（共 36 张高精度精灵图）** 为主角，同时保留 **4 态手绘贴纸奶茶杯** 作为一键可切的低调模式，无缝融入 Mac 刘海与屏幕顶部边缘。

## ✨ 核心特性

- **默认「高调人像模式」：苗苗 4 态 Q 版手绘形象常驻（刘海栏 + 展开面板 + 菜单栏头像徽章）**
  - **打盹（`idle`）**：抱枕头安心小憩，轻柔呼吸律动
  - **干活（`working`）**：开心敲 MacBook + 活力轻跳与星光闪烁
  - **等你（`attention`）**：高举珊瑚红 `!` 提示牌 + 呼吸雷达脉冲环（红灯优先）
  - **完工（`done`）**：捧奶茶开心比耶 + 暖金与清翠闪烁星芒
- **点击 & 定时 7 组 4 帧手绘小剧场（原位丝滑切换，绝不遮挡工作区）**
  - **点一下苗苗**：按 **慢品奶茶 → 托腮亮灯 → 放大镜抓 Bug ✓ → 专注敲码测用例 → 耳机听歌摇摆 → 伸个大懒腰 → 犯困打盹惊醒** 7 组 4 帧动效轮播，并弹出专属短句
  - **定时表演**：每隔约 30 秒自动按当前状态演出一小段小剧场，随后丝滑切回常驻状态形象
- **可选「低调奶茶模式」：4 态手绘贴纸奶茶杯一键切换**
  - 在展开面板右上角 **`···` → 显示形象** 或顶部菜单栏即可随时切换 **`高调人像` / `低调奶茶`**
  - 低调模式下显示 4 态手绘贴纸奶茶杯（`静置 / 泡茶 / 停泡 / 满杯`），点击杯子依旧可以原地召唤苗苗彩蛋
- **全平台 AI Agent 状态监控**：支持 Antigravity、Codex、Claude Code、WorkBuddy、Cursor、千问办公、OpenCode、Cline / Roo，红/黄/绿三色红绿灯实时同步，并按各模型公司官方 Logo 配色与迷你矢量图标直观区分各平台 Token 用量。
- **苹果深空灰极简毛玻璃体验**：支持 120Hz ProMotion 原生流畅动效与低功耗智能降频。

## 🛠 本地编译与运行

需要 macOS 14.0+ 与 Swift 5.9+（Xcode 或 Command Line Tools）：

```bash
./scripts/build_app.sh
open build/MiaoIsle.app
```

生成专属视觉预览图（可选）：

```bash
build/MiaoIsle.app/Contents/MacOS/MiaoIsle --snapshot-preview /tmp/miaoisle_preview
```

## 📁 目录结构

- `Sources/AITrafficLightCore/`：AI Agent 状态监控、Token 统计与推送服务
- `Sources/AITrafficLightApp/`：SwiftUI / AppKit 极简状态岛、苗苗常驻 4 态 & 7 组 4 帧渲染引擎与可选奶茶杯模式
- `Sources/AITrafficLightApp/Resources/`：36 张 `miaomiao_*.png` 专属精灵图（32 张苗苗人像动作 + 4 张手绘贴纸奶茶杯，256×256 RGBA）
- `scripts/build_app.sh`：一键编译、打包并签名 `build/MiaoIsle.app`
