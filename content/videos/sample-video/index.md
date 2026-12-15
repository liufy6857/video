---
title: "示例视频 — 替换成你的第一个视频"
date: 2026-12-15T00:00:00+08:00
platforms: ["bilibili"]
video_id: "BV1GJ411x7h7"
description: "这是一个占位示例。把 video_id 换成你的 B 站 BV 号，或改成 YouTube 平台 + 视频 ID，即可正常播放。"
---

这是一个**占位示例视频**，用于演示站点的完整结构和播放器内嵌效果。

## 如何新增一个视频

在 `content/videos/` 下新建一个目录，写入 `index.md`，front matter 填：

```yaml
title: "视频标题"
date: 2026-12-15T00:00:00+08:00
platforms: ["bilibili"]      # bilibili 或 youtube
video_id: "BVxxxxxxxxxx"     # B 站 BV 号，或 YouTube 的 11 位视频 ID
description: "一句话简介"
```

封面图放在同一目录下，命名为 `cover.jpg`（或 `cover.png` / `cover.webp`），会自动作为卡片封面和分享缩略图。

- **B 站**：`video_id` 填 `BV` 开头的 10 位码（如 `BV1GJ411x7h7`）；
- **YouTube**：`platforms` 改为 `["youtube"]`，`video_id` 填视频 URL 里的那串 ID（如 `dQw4w9WgXcQ`）。
