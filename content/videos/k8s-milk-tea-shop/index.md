---
title: "从一家奶茶店讲透 K8s｜讲透系列 12"
date: 2026-12-04T00:25:26+08:00
platforms: ["bilibili"]
video_id: "BV1J5k1zUEF3"
description: "用一家奶茶店的几次翻车，从零讲清楚 K8s：期望状态与自愈、Deployment、Service、探针、滚动更新与回滚、灰度、自动扩缩容（HPA）。"
---

周六中午，店里一台租来的机器坏了。下单有三份顶着，等餐只开了一份，阿杰翻聊天记录手敲命令，四十分钟才恢复。为什么要等一个人抄对一条命令？

用一家奶茶店的几次翻车，从零讲清楚 K8s：

- 期望状态与自愈
- Deployment
- 资源预约与 Pending
- Service
- 就绪探针与存活探针
- 滚动更新与回滚
- 灰度发布
- 自动扩缩容（HPA）
- 核心组件

店里的故事是情景演示，技术实测数据来自笔记本上的 kind 环境。

> 来源：[哔哩哔哩 · 摆烂的小松薯](https://www.bilibili.com/video/BV1J5k1zUEF3/)