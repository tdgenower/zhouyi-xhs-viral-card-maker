# Zhouyi XHS Viral Card Maker

把周易卦辞书页，做成一组可以直接发小红书的图文卡。

这个 Codex skill 的目标很简单：你给它卦辞图片、PDF 截图或提取文本，它会读内容、抓主旨、改成更适合小红书传播的表达，再生成固定风格的 HTML/CSS 和高清 PNG。

## 它会做什么

- 分析周易/易经卦辞图片里的主题、卦象、关键句和六爻内容
- 把原文改写成更像小红书爆款笔记的表达
- 保留一套稳定的国风阅读卡片视觉
- 生成 `cover + 6` 页竖版 HTML 卡片
- 渲染高清 PNG，默认 `4320 x 5760`
- 生成一份可直接发布的小红书标题和正文

## 适合谁

- 正在做周易、国学、传统文化内容的人
- 想把书页内容整理成小红书卡片的人
- 想保留审美统一，又希望文案更有点击和收藏欲的人

## 安装

把这个文件夹放到 Codex skills 目录：

```text
C:\Users\<你的用户名>\.codex\skills\zhouyi-xhs-viral-card-maker
```

或者直接在 skills 目录里克隆：

```powershell
cd $env:USERPROFILE\.codex\skills
git clone https://github.com/<your-name>/zhouyi-xhs-viral-card-maker.git
```

重启 Codex 后，就可以直接调用这个 skill。

## 用法

你可以这样说：

```text
用 zhouyi-xhs-viral-card-maker 处理这几张卦辞图片，生成小红书爆款卡片、HTML 和 PNG。
```

也可以给一个本地文件夹：

```text
用 zhouyi-xhs-viral-card-maker 处理 E:\我的周易资料\观卦
```

默认输出结构：

```text
观卦-爆款修改版/
  输出HTML/
    guan-viral-vertical.html
    guan-viral-vertical.css
    guan-viral-vertical-single.html
  输出PNG-4x-no-border/
    guan-viral-vertical-single-01-4x.png
    ...
  小红书文案-爆款修改版.md
```

## 工作流

1. 读取图片、PDF 截图或提取文本
2. 提炼卦名、卦象、主旨、关键隐喻和六爻
3. 改写为小红书爆款表达
4. 生成固定风格 HTML+CSS
5. 内联 CSS，生成 single HTML
6. 调用浏览器渲染 PNG
7. 检查图片数量、尺寸和白边

## 依赖

- Codex skills
- Windows PowerShell
- Chrome 或 Edge，用于把 HTML 渲染成 PNG

渲染脚本在 `scripts/render_html_to_png.ps1`，默认会优先找 Chrome，如果没有 Chrome，会尝试 Edge。

## 视觉风格

默认是稳定的周易阅读卡片风格：

- 暖白纸感背景
- 酒红色标题
- 深墨色正文
- 低饱和绿、蓝、金作为辅助色
- 1080 x 1440 竖版卡片

这个 skill 的重点不是换皮，而是把文字内容改到更适合小红书阅读和收藏。

## License

MIT
