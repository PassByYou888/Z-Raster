# Z-Raster 许可协议统一说明

> 适用项目：`Z-Raster`（GitHub：`PassByYou888/Z-Raster`）
> 规范版本：Z 系 GitHub 开源项目《许可协议统一规范》v1.0（2026-12-21）
> 整理基线：`main` 分支提交 `4344c58`（整理前 HEAD）；本文件只汇总许可事实，不替代根 `LICENSE` 与第三方许可原文，也不构成法律意见。

## 1. 结论速览

- 项目定位：Object Pascal 光栅渲染、图像编解码与 DrawEngine 全量库 + 19 台 LCL 演示
- 根许可：**GPL-3.0-or-later（README 许可段明确 GPL-3.0-or-later）**
- SPDX 标识：`GPL-3.0-or-later`
- 版权归属：Copyright (C) 2024-2026 老张（PassByYou888）；第三方版权归各权利人
- 根许可全文：`LICENSE`（GNU GPL v3.0 全文）
- 第三方材料登记：`THIRD_PARTY_NOTICES.md` 逐项清单 + `LICENSES/` 许可全文
- 许可结构：GPL-3.0-or-later 主许可 + 音频/图形第三方闭包原许可（已登记并附全文）
- 商业分发关注度：**中**。第三方已登记并附全文；仍含 Serpent、字体资源、历史密码/音频组件与 H.264/H.265 专利等残余边界。

## 2. 原创部分与许可范围

`source/` 由 Z 系母体经 CodeBuilder 导出并把命名空间统一改为 `ZR.*`；包含作者的 Z 基础库、光栅库与渲染引擎，也包含大量第三方/派生组件，不是全部作者原创。

## 3. 第三方组件与派生来源

- 图形与图像：AGG 2.4 / AggPasMod（AGG 2.4 Public License）、pascal_jls（MIT）、CharLS 参考（BSD-3-Clause）、IJG JPEG（IJG License）、libwebp 派生（BSD-3-Clause，Google）。
- H.264 / H.265：`ZR.h264.*`（含 Fev H.264 GPLv3-or-later 来源）与 `ZR.h265.*`（含 FFmpeg HEVC LGPL-2.1-or-later 派生）。
- 基础与多媒体闭包：JsonDataObjects（MIT）、mbed TLS Blowfish（Apache-2.0）、MD5 汇编（MPL-2.0 或 LGPL-3.0-or-later）、Google Snappy（BSD-3-Clause）、libopus 1.5.2（BSD-3-Clause）、MiniAudio 0.11.26（Unlicense / MIT-0）、同作者 Z 音频家族组件（MIT，见 `LICENSES/MIT-Z-audio-family.txt`）。
- `ZR.FFMPEG.*` 是作者编写的 FFmpeg 9.0.2 动态库绑定；FFmpeg 9.0.2 预编译动态库作为 GitHub Release 附件分发，不放入源码树；源码树不含 FFmpeg 源码或二进制。
- 完整逐项见 `THIRD_PARTY_NOTICES.md` 与 `LICENSES/`（AGG-2.4、Apache-2.0、BSD-3-Clause-CharLS、BSD-3-Clause-libopus、BSD-3-Clause-libwebp、IJG、LGPL-2.1、LGPL-3.0、miniaudio-upstream、MIT 等）。

## 4. 非代码资产、预编译产物与外部依赖

- 内置默认位图字体等资源与演示测试图；19 张演示截图由本仓库演示实际运行生成。
- FFmpeg 9.0.2 共享库仅作为 Release 附件，不随 Git 树分发；随仓可能包含 Win64 汇编对象。

## 5. 专利、标准与名称

- H.264/AVC、H.265/HEVC 及部分音频编解码标准涉及独立专利许可体系；GPL 只涉及版权，不授予专利许可。
- 商业分发编解码器或包含其的硬件/应用前需自行评估专利许可。

## 6. 分发义务与使用前自评

- 分发源码或二进制前：保留 `LICENSE`、版权声明与源文件头归属；随分发附带仓库现有 `THIRD_PARTY_NOTICES.md` 与 `LICENSES/` 中的第三方声明与全文。如项目为 GPL 许可，须按 GPLv3 提供对应源码并沿用同一许可。
- 修改第三方文件时：保留原版权头与许可声明，并注明修改内容与日期。
- 商业分发、闭源集成、应用商店或硬件内置前：逐项核对第 3、4、5 节的第三方条款与专利状态；GPL 项目不得把衍生作品改为闭源专有许可。
- 不接受任一残余风险时：先替换相关组件或取得授权，否则不要使用或分发。

## 7. 残余风险与待办

- Serpent、内置位图字体等残余边界见 notices §2。
- H.264 的 Fev 来源与 H.265 的 FFmpeg LGPL 派生需保留相应版权、许可与修改声明。
- Delphi 侧只编译核心与界面单元，未运行 GUI；运行验证仅在 Lazarus/FPC 下完成。
- 未验证 Linux/macOS/移动端。

## 8. 维护规则

- 根 `LICENSE` 是根许可的唯一权威文本；本文件只做汇总，冲突时以根许可与第三方原文为准。
- 新增或升级第三方代码、资源、预编译产物时，同步更新 `THIRD_PARTY_NOTICES.md`、`LICENSES/`、源文件头与本文件。
- 第三方许可不得被根许可覆盖或重写；不得删除上游版权头与许可文本。
- 修改本文件须更新整理日期与基线提交。

## 9. 声明

本文件不构成法律意见，不提供专利 FTO 分析，也不构成权利无瑕疵担保。采用前请按自身使用场景核对全部许可原文；有商业或合规疑问时咨询专业律师。
