# 苗屿（MiaoIsle）

一款纯原生 **macOS** 极简刘海栏 AI 助手状态岛，以 **与苗苗同画风的 4 态手绘贴纸奶茶杯** 与 **「苗苗」7 组 4 帧专属手绘彩蛋动效（共 36 张高精度精灵图）** 为核心，零多余视觉负担，无缝融入 Mac 刘海与屏幕顶部边缘。

## ✨ 核心特性

- **日常 4 态手绘贴纸奶茶杯（零打扰常驻 + 左右对称玻璃胶囊）**
  - **静置（`idle`）**：低饱和灰棕小花奶茶杯，安静不抢视线
  - **泡茶（`working`）**：暖焦糖奶油爱心奶茶杯 + 缓缓升起的两缕温润热气
  - **停泡（`attention`）**：草莓粉花微倾奶茶杯 + 周期轻颤 + 呼吸珊瑚红雷达点（红灯优先）
  - **满杯（`done`）**：清翠抹茶嫩叶奶茶杯 + 柔和暖金与清翠三连闪烁星芒
- **苗苗隐藏彩蛋（框内偶发 / 点击召唤，绝不往下掉出刘海）**
  - **点一下奶茶杯**：原地弹性淡入「苗苗」互动，按 **慢品奶茶 → 托腮亮灯 → 放大镜抓 Bug ✓ → 专注敲码测用例 → 耳机听歌摇摆 → 伸个大懒腰 → 犯困打盹惊醒** 7 组 4 帧小剧场轮播，并弹出专属短句
  - **偶发客串**：每隔约 48 秒（或任务刚进入待处理 / 已完成时），苗苗会在刘海左框原位悄悄露脸，随即温柔淡回奶茶杯，全程不遮挡浏览器标签栏与工作区
- **全平台 AI Agent 状态监控**：支持 Antigravity、Codex、Claude Code、WorkBuddy、Cursor、千问办公、OpenCode、Cline / Roo，红/黄/绿三色红绿灯实时同步，并按各模型公司官方 Logo 配色与迷你矢量图标直观区分各平台 Token 用量。
- **自定义菜单栏奶茶杯图标 + 苹果深空灰极简毛玻璃体验**：展开面板清爽克制，保留 120Hz ProMotion 原生流畅动效与低功耗智能降频。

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
- `Sources/AITrafficLightApp/`：SwiftUI / AppKit 极简状态岛、4 态奶茶/花茶杯与苗苗 7 组 4 帧渲染引擎
- `Sources/AITrafficLightApp/Resources/`：32 张 `miaomiao_*.png` 专属精灵图（256×256 RGBA）
- `scripts/build_app.sh`：一键编译、打包并签名 `build/MiaoIsle.app`
