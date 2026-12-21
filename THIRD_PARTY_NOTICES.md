# THIRD_PARTY_NOTICES — 第三方来源、版权与许可说明

本文档记录 `Z-Raster` 仓库（GitHub: `PassByYou888/Z-Raster`）中不属于作者（老张 / PassByYou888）完全原创的代码、表格、算法移植与资源，以及它们各自的版权和许可。本文档与 [`LICENSES/`](LICENSES/) 一起构成仓库的第三方许可合规材料；**不是法律意见**。

## 0. 总体结论

- 本仓库根目录 [`LICENSE`](LICENSE) 为 GNU GPL v3.0 全文，仓库整体按 GPL-3.0 分发。
- `source/` 由 Z 系母体代码经 CodeBuilder 导出、PascalUnitRewriteTool 改名为 `ZR.*` 命名空间得到，不是全部作者原创：其中包含作者的 Z 基础库、光栅库与渲染引擎，也包含下列第三方组件、移植与参考实现。
- 本仓库**源码树不包含 FFmpeg 源码或 FFmpeg 二进制**：`ZR.FFMPEG.*` 是作者编写的 FFmpeg 动态库绑定（Pascal 头文件翻译与封装），运行需要目标系统提供匹配版本的 FFmpeg 9.0.2 动态库。FFmpeg 9.0.2 预编译动态库作为 GitHub Release 附件分发（见 1.10），不放入 `source/` 或仓库其它目录。
- H.264/AVC、H.265/HEVC 等标准涉及独立的专利许可体系，**GPL 只涉及版权，不授予专利许可**；商业分发编解码器前请自行评估。

## 1. 逐项归属与许可

### 1.1 Z 基础库、光栅库、渲染引擎与 FFmpeg 绑定

- **文件**: `source/ZR.Core*.pas`、`ZR.PascalStrings.pas`、`ZR.MemoryStream.pas`、`ZR.MemoryRaster.pas`、`ZR.DrawEngine*.pas`、`ZR.Geometry*.pas`、`ZR.FFMPEG*.pas`、`ZR.h264*.pas`（作者编写部分）、`ZR.h265*.pas`（作者编写部分）等。
- **版权**: Copyright (C) 2024-2026 老张 (PassByYou888)。
- **许可**: GPL-3.0。

### 1.2 AGG / AggPasMod（`source/ZR.Agg.*`）

- **文件**: `source/ZR.Agg.*.pas` 与相关 `.inc`（约 134 个单元/包含文件）。
- **上游版权**: Anti-Grain Geometry Copyright (C) 2002-2005 Maxim Shemanarev；Pascal port Copyright (c) 2005-2006 Milan Marusinec；AggPasMod fork Copyright (c) 2012-2017 Christian-W. Budde。
- **许可**: Anti-Grain Geometry 2.4 Public License，全文见 [`LICENSES/AGG-2.4.txt`](LICENSES/AGG-2.4.txt)。原版权头保留。

### 1.3 pascal_jls 与 CharLS 参考（JPEG-LS 兼容路径）

- **文件**: `source/ZR.JLS.*`、`ZR.MemoryRaster.pas` 中的 JPEG-LS 兼容路径。
- **pascal_jls**: Copyright (c) 2018 zekiguven（<https://github.com/zekiguven/pascal_jls>），MIT，见 [`LICENSES/MIT.txt`](LICENSES/MIT.txt)。
- **CharLS 参考**: JPEG-LS 算术编码/缓存逻辑参照 CharLS（<https://github.com/team-charls/charls>，BSD-3-Clause，Copyright (c) 2007, Jan de Vaan and Victor Derks），见 [`LICENSES/BSD-3-Clause-CharLS.txt`](LICENSES/BSD-3-Clause-CharLS.txt)。

### 1.4 IJG JPEG（`source/ZR.MemoryRaster.JPEG.*`）

- **上游版权**: Copyright (C) 1991-1998, Thomas G. Lane；Pascal 翻译/整理含 Nils Haeck（SIMDesign）记录。
- **许可**: IJG License，见 [`LICENSES/IJG.txt`](LICENSES/IJG.txt)。

### 1.5 libwebp 参考实现派生（`source/ZR.MemoryRaster.WEBP.pas` 及相关 inc）

- **上游版权**: Copyright (c) 2010, Google Inc. All rights reserved.
- **许可**: BSD-3-Clause，见 [`LICENSES/BSD-3-Clause-libwebp.txt`](LICENSES/BSD-3-Clause-libwebp.txt)。不得使用 Google 名称背书。

### 1.6 H.264（`source/ZR.h264.*`、`ZR.h264.Dec.*`、`ZR.DrawEngine.H264.pas` 等）

- **来源**: Z-H264 项目（<https://github.com/PassByYou888/Z-H264>，GPL-3.0-or-later）；其历史来源包含 David Pethes（Fev）的 H.264 代码（GPLv3-or-later）及作者老张的 Z 框架适配。
- **汇编 / SIMD**: `h264_simd_x64.s/.obj`、`pixel_4x4_x64.s/.obj`、`frame_x64.asm/.obj`、`intra_pred_x64.asm/.obj`、`motion_comp_x64.asm/.obj`、`pixel_x64.asm/.obj`、`x64inc.asm`、`yasm.exe` 等。
- **许可**: GPL-3.0-or-later；保留原项目版权与许可提示。

### 1.7 H.265（`source/ZR.h265.*`、`ZR.h265.CabacDec.Data.inc`、`ZR.h265.Tables.*.inc`、`ZR.DrawEngine.H265.pas` 等）

- **上游版权**: FFmpeg `libavcodec/hevc_cabac.c` 文件头声明 Copyright (c) 2012-2013 Guillaume Martres、Copyright (c) 2012-2013 Gildas Cocherel，FFmpeg 项目及其贡献者保留其他版权。
- **上游许可**: FFmpeg 主体为 LGPL-2.1-or-later，全文见 [`LICENSES/LGPL-2.1.txt`](LICENSES/LGPL-2.1.txt)；另经 Z-H265 项目（<https://github.com/PassByYou888/Z-H265>，GPL-3.0-or-later）整理发布。
- **修改声明**: 相关代码经过 Pascal 化、8-bit 4:2:0 子集裁剪、接口与命名重写及 Z 框架适配；修改后的文件仍受 LGPL-2.1-or-later 与 GPL-3.0-or-later 约束。
- **汇编 / SIMD**: `h265_simd_x64.s/.obj`、`h265_deblock_x64.s/.obj`、`h265_xform_avx2.s/.obj` 等。

### 1.8 MiniAudio Pascal 移植（`source/ZR.MiniAudio.*`）

- **文件**: 13 个最小依赖单元（Backend.AAudio/ALSA/CoreAudio/Null/WASAPI/WinMM、ChannelConverter、Convert、Device、DeviceIntf、RingBuffer、Types、Utils）。
- **来源**: 对 [mackron/miniaudio](https://github.com/mackron/miniaudio) 0.11.26 的纯 Pascal 重写/移植（作者完成，单独发布于 MiniAudioPortPascal）。
- **上游许可**: miniaudio 上游采用 Unlicense（公有领域）与 MIT-0 双许可，见 [`LICENSES/miniaudio-upstream.txt`](LICENSES/miniaudio-upstream.txt)。

### 1.9 其他

- **BASS API 声明**: `source/ZR.Sound.Bass.API.pas` 为 Bass 音频库接口的 Pascal 声明，供 FFmpeg 播放器使用；Bass 本身为 un4seen developments 的产品，不随本仓库分发。
- **MD5 / 加密等基础单元**: 母体基础库中的 MD5、Cipher 等实现，其第三方来源（FastMD5、mbed TLS Blowfish、Serpent 参考实现提示等）与 Z 系其他仓库一致；正式商业发布前应核对对应文件头的归属与许可提示。
- **OpenCV 算法口径**: 部分视觉辅助算法参考 OpenCV（4.x Apache-2.0 / 早期 3.x BSD-3-Clause）的公开算法与接口口径重写，不包含完整 OpenCV 工程；保留 OpenCV 归属与 NOTICE。
- **历史 AES / Int128 残留（重要）**: `source/ZR.AES.pas` 与 `source/ZR.Int128.pas` 的文件头仍保留 EldoS / Alexander Ionov 与 eStreamSoftware/delphi-int128 的历史来源注释（许可未明确留档）；本仓库尚未替换为 Z-H265 的 clean-room 版本，发布前需替换并复测。
- **FastMM5**: 旧仓库 `source` 中的 `FastMM5.pas` 已在本轮导出中移除，不在当前 `source/` 内。

### 1.10 FFmpeg 9.0.2 预编译动态库（GitHub Release 附件，不在源码树）

- **位置**: GitHub Release `v1.0.0` 的附件 `Z-Raster-FFmpeg-9.0.2-prebuilt.zip`（全平台总包）与 `ffmpeg-9.0.2-prebuilt-<platform>.7z`（10 个平台单包：`win64`、`win32`、`winarm64`、`linux64`、`linux-arm64`、`linux-loongarch64`、`freebsd-x64`、`macos-x64`、`macos-arm64`、`android-arm64`），仓库源码树内不分发。
- **对应绑定**: `ZR.FFMPEG.*`，ABI 主版本 avutil 61 / avcodec 63 / avformat 63 / avfilter 12 / avdevice 63 / swscale 10 / swresample 7（FFmpeg 9.0.2）。
- **上游**: FFmpeg 9.0.2（<https://ffmpeg.org/>）。`win64` 取自 gyan.dev 官方 `ffmpeg-9.0.2-full_build-shared-win64.7z`（包 SHA-256 `4d2060a8b34a940aa47d785142055bb92a63053781e55f2ace4546edd519a8f5`，完整构建，含 libx264 / libx265）；其余 9 个平台由 FFmpeg n9.0.2 源码以 `--enable-gpl --enable-libx264` 自构建（libx264 静态链接进 libavcodec，不含 libx265 及其它可选外部编解码器）。
- **许可**: GPL v3（官方 win64 完整构建及自构建平台均为 GPL v3）；每个包内附 `LICENSE.txt`（GPL v3 全文）、`README.md` 与 `SHA256SUMS.txt`。再分发时须保留这些文件及声明。
- **来源说明**: 取自 `<core-lib>\ffmpeg\prebuilt\`（`Z.FFMPEG` 9.0.2 工程的预编译库目录，含 10 个平台、70 个动态库，SHA-256 校验 72/72 通过）。

## 2. 仍需注意的来源/合规边界

1. **内置默认位图字体资源**：`source/MemoryRaster_DefaultFont.RES`、`MemoryRaster_LargeFont.RES`、`MemoryRasterFont.zFont`、`MemoryRasterLargeFont.zFont` 等为位图字体缓存资源，仓库内未记录原始字体名称与许可；商业发布前应补充原字体许可证明，或改用许可明确的开源字体重新生成替换。
2. **Serpent / MARS / Twofish 等密码算法实现提示**：母体 `Z.Cipher.imp_*` 部分注释提到参考实现（如 Serpent 官方参考实现），源文件内未单独声明许可；商业发布前应确认或改写。
3. **H.264 / H.265 / HEVC 专利**：Access Advance、Via LA 等专利池管理相关许可；本仓库不提供专利授权或 FTO 分析。
4. **FFmpeg 许可**：FFmpeg 以 LGPL/GPL 发布（取决于编译配置）；分发 FFmpeg 动态库时须遵守其许可并保留声明。本仓库 Releases 附件中的 FFmpeg 9.0.2 预编译库为 GPL v3（含 libx264，win64 还含 libx265），包内附 `LICENSE.txt`；使用或再分发前请阅读包内 `README.md`。

## 3. 维护规则

- 新增任何第三方代码、表或资源时，必须同步更新本文件和 `LICENSES/`，并在源文件保留原作者版权与许可提示。
- 禁止把来源不明或许可不兼容的代码（尤其 GPLv2-only 的 x265 源码）粘贴进本仓库。
- 本文档最后更新：2026-12-20。