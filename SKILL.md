---
name: zhouyi-xhs-viral-card-maker
description: Create Xiaohongshu viral-style Zhouyi hexagram cards from book page images or extracted notes. Use when the user provides 易经/周易卦辞图片、PDF截图、卦象讲解、卦名内容 and wants the workflow used in the 32-64卦爆款修改版: analyze source images, rewrite into high-click Xiaohongshu copy, generate fixed-style HTML+CSS, render 4x PNG cards, and write a publish-ready caption.
---

# Zhouyi Xiaohongshu Viral Card Maker

## Role

Turn Zhouyi hexagram source images or notes into a complete Xiaohongshu package in the same style as the 32-64卦爆款修改版:

1. Read the provided page images or extracted text.
2. Analyze the hexagram meaning and preserve the source thesis.
3. Rewrite the content into viral Xiaohongshu-style copy: strong hook, life scene, modern decision insight, collectible takeaways.
4. Generate fixed-style vertical HTML+CSS cards.
5. Inline CSS and render high-resolution PNG images.
6. Write a short publish-ready Xiaohongshu caption.

Default output is a new folder named `{卦名}-爆款修改版`. Never overwrite the user's original source folder unless explicitly asked.

## Trigger Scenarios

Use this skill when the user asks for any of these:

- “用图片做一组周易小红书爆款卡片”
- “根据这几页卦辞生成小红书文案、HTML 和 PNG”
- “按 32-64 卦爆款修改版的逻辑处理这个卦”
- “把某卦改成更容易收藏/转发的小红书版本”
- “我给你书页图片，你分析内容并生成可发布的图文笔记”

## Workflow

### 1. Ingest Images Or Text

- Read every provided image carefully; if a PDF or extracted text exists, use it as the source of truth.
- Extract the source thesis, key metaphors, hexagram name, trigram label, judgment phrases, and six yao when present.
- Do not quote long book passages verbatim. Paraphrase and synthesize.
- If OCR is uncertain but the missing part affects meaning, ask for a clearer image; otherwise continue and state the assumption.

### 2. Build Viral Content

Read `references/viral-content-standards.md` when drafting the card copy.

Required content shape:

- Cover hook: “你不是……，只是……” / “有些……不是坏事……” style, grounded in the source.
- Page 1: 卦象与判断, turning the source thesis into a modern pain point.
- Page 2: 书中叙事, explain the source metaphor in human language.
- Page 3: 卦名与象意, connect trigram image to life structure.
- Page 4: 六爻速读, six compact modern interpretations when source includes six yao. If not, create a careful six-stage reading from the hexagram logic.
- Page 5: 现代情境, three concrete moments where readers can use the hexagram.
- Page 6: 小结, three collectible sentences.
- Caption: short, conversational, with required tags.

Tone:

- More viral than the old `zhouyi-xhs-card-maker`, but still calm and credible.
- Avoid fatalistic fortune-telling.
- Avoid empty slogan stacking; every hook should explain a real life situation.

### 3. Generate HTML+CSS

Use `assets/narrative-template.html` and `assets/narrative-template.css`.

Rules:

- Keep the visual system stable: `1080 x 1440`, pale paper background, wine red headings, restrained green/blue/gold accents.
- Do not change the overall color tone or visual style unless the user explicitly asks.
- Replace text content, not the design language.
- Default page count: cover + 6 content pages.
- Put output in:

```text
{卦名}-爆款修改版/
  输出HTML/
    {slug}-viral-vertical.html
    {slug}-viral-vertical.css
    {slug}-viral-vertical-single.html
  输出PNG-4x-no-border/
    {slug}-viral-vertical-single-01-4x.png
    ...
  小红书文案-爆款修改版.md
```

### 4. Render PNG

First inline CSS:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\make_single_html.ps1 `
  -HtmlPath "C:\path\to\slug-viral-vertical.html" `
  -CssPath "C:\path\to\slug-viral-vertical.css" `
  -OutPath "C:\path\to\slug-viral-vertical-single.html"
```

Then render PNG:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\render_html_to_png.ps1 `
  -HtmlPath "C:\path\to\slug-viral-vertical-single.html" `
  -OutDir "C:\path\to\输出PNG-4x-no-border" `
  -Scale 4
```

Default export size at `Scale 4`: `4320 x 5760`.

Always verify:

- PNG count matches page count.
- Each PNG has expected dimensions.
- No pure-white right or bottom export border remains.
- Open at least one early page and one late page when practical to check for obvious text overflow.

### 5. Final Response

Give the user:

- The new folder path.
- The HTML path.
- The single-file HTML path.
- The PNG folder path.
- The caption file path.
- PNG count and dimensions.
- Any skipped or uncertain source files.

Keep the final response concise.

## Notes

- This skill is the viral/default successor to `zhouyi-xhs-card-maker`; do not edit or overwrite that older skill.
- For batch work, create a TSV or Markdown output manifest in the parent folder.
- If the user asks to preserve an existing HTML's style, copy that CSS and only change text/copy.
- Browser rendering is preferred for PNG export; do not use image generation for HTML-to-PNG.
