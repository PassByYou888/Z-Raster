# Z-Raster

> 中文版：[README.md](README.md) | English version: [README_en.md](README_en.md)

**Z 系光栅与渲染引擎的独立化发行库：纯 Pascal（Object Pascal）实现的 `TMRaster` 光栅容器、Agg 抗锯齿光栅化器、内存图像编解码、2D/3D/图表/UI 渲染引擎，并内置 H.264 / H.265 编解码与 FFmpeg 绑定，统一 `ZR.*` 命名空间，兼容 Delphi 与 FPC，GPL-3.0 许可证。**

## 这个仓库有什么用

- **光栅底座**：`ZR.MemoryRaster` 提供统一的 `TMRaster` 内存光栅、像素格式转换、字体与文本栅格化、几何绘制；`ZR.MemoryRaster.PNG` / `ZR.MemoryRaster.WEBP` / `ZR.MemoryRaster.JPEG.*` 提供内置编解码；`ZR.MemoryRaster.CVTOOL.*` 提供 60 余个图像处理与视觉算子（滤波、形态学、边缘、角点、特征匹配、光流、分割等）。
- **抗锯齿光栅化器**：`ZR.Agg.*` 是独立化的 Agg 风格 2D 矢量光栅化引擎（路径、裁剪、渐变、混合、扫描线、像素格式处理器等 134 个单元）。
- **渲染引擎**：`ZR.DrawEngine` 及其扩展覆盖 2D 渲染、`ZR.DrawEngine.Chart.*` / `ZR.DrawEngine.ScriptChart.*` 数据可视化图表、`ZR.DrawEngine.Coord3D` 三维坐标系、`ZR.DrawEngine.UI.*` 控件与窗口系统、`ZR.DrawEngine.H264` / `ZR.DrawEngine.H265` / `ZR.DrawEngine.Y4M` 视频帧渲染，以及 FMX / VCL / LCL 三种界面后端。
- **视频编解码**：纯 Pascal 的 `ZR.h264.*`（解码器与编码器、Reader/Writer、帧与参数集）和 `ZR.h265.*`（HEVC 解码器与编码器、Reader/Writer）；`ZR.FFMPEG.*` 提供 FFmpeg 动态绑定（Reader / Writer / Player1~3 / Pusher / GPU / ExtractTool / DataMarshal），用于容器读写、硬件加速与流媒体推拉。
- **跨编译器、可裁剪**：全部 `source` 目录下单元均跨平台设计，特定平台后端在单元名或子目录标注 `FMX`、`VCL`、`LCL` 字样；可整体使用，也可按单元依赖裁剪。

### 适用场景

- 需要纯 Pascal、无外部运行时依赖的内存图像处理、栅格化与 2D/3D 矢量渲染。
- 在 Delphi（FMX / VCL）或 Lazarus/FPC（LCL）桌面程序中嵌入自绘控件与数据可视化图表。
- 需要把视频解码为光栅帧直接进入渲染管线，或用 FFmpeg 处理容器、播放与推流。
- 作为 Z 系音视频技术体系的基础层：为 Z-MediaKit、Z-H264、Z-H265 等仓库提供光栅、渲染与共享基础单元。
- 若需要图形界面应用框架或流媒体应用，本仓库不承担：前者可基于 `ZR.DrawEngine` 自建，后者可选用 Z-MediaKit。

## 体系结构

| 层次 | 单元组 | 作用 |
|---|---|---|
| 基础闭包 | `ZR.Core`、`ZR.PascalStrings`、`ZR.MemoryStream`、`ZR.Geometry2D/3D`、`ZR.ListEngine`、`ZR.ZDB*`、`ZR.Learn.*` 等 | 内存管理、字符串、容器、几何、线性代数与统计的最小依赖闭包 |
| 光栅容器与图像编解码 | `ZR.MemoryRaster`、`ZR.MemoryRaster.PNG/WEBP/JPEG.*`、`ZR.MemoryRaster.CVTOOL.*` | `TMRaster`、像素格式、PNG/WEBP/JPEG 编解码、图像处理算子 |
| 矢量光栅化 | `ZR.Agg.*` | 路径、裁剪、扫描线、混合、渐变、像素格式处理器 |
| 渲染引擎 | `ZR.DrawEngine*`、`ZR.DrawEngine.Chart.*`、`ZR.DrawEngine.UI.*`、`ZR.DrawEngine.Coord3D*`、`ZR.DrawEngine.FMX/VCL/LCL.*` | 2D/3D 绘制、图表、UI 控件、平台后端 |
| 视频编解码 | `ZR.h264.*`、`ZR.h265.*`、`ZR.DrawEngine.H264/H265/Y4M` | H.264 / H.265 编解码与帧渲染桥接 |
| 媒体容器与播放 | `ZR.FFMPEG.*`、`ZR.MiniAudio.*`、`ZR.Sound.Bass.API` | FFmpeg 绑定、读取/写入/播放/推流/GPU；播放器和 MiniAudio 最小依赖 |
| 旧 demo 兼容单元 | `ZR.GBK*`、`ZR.NLP.Tables`、`ZR.MH*`、`ZR.TextTable`、`ZR.ZDB.FileIndexPackage_LIB`、`ZR.ZDB2.Json` | 仅用于旧 `tools/` 与历史示例工程的单元名兼容，光栅与渲染核心不依赖它们 |

## 仓库结构与使用

```text
Z-Raster/
├── source/                  # 全部 ZR.* 单元、.inc、.asm/.s/.obj、资源与字体（658 个文件）
├── tools/                   # 旧版辅助工具（原样保留）
├── source-data/             # 可复现源头：CodeBuilder 配置、PRP 任务单与 OX2 模型、说明
├── LICENSE                  # GPL-3.0
├── THIRD_PARTY_NOTICES.md   # 第三方组件与风险提示
├── llms.txt                 # 面向大语言模型的仓库索引
├── README.md / README_en.md
└── clear_with_dcu.bat
```

> 旧 `Samples/` 与 `FFMPEGBuildeDone/` 已从仓库移除；FFmpeg 预编译库改由 GitHub Releases 附件分发（见下节）。

### FFmpeg 9.0.2 预编译库（Releases 附件）

`ZR.FFMPEG.*` 绑定的是 **FFmpeg 9.0.2**（ABI 主版本：avutil 61 / avcodec 63 / avformat 63 / avfilter 12 / avdevice 63 / swscale 10 / swresample 7）。对应平台的预编译动态库不放入源码树，而是作为 [v1.0.0 Release](https://github.com/PassByYou888/Z-Raster/releases/tag/v1.0.0) 的附件提供：

- `Z-Raster-FFmpeg-9.0.2-prebuilt.zip`：全部 10 个目标平台的总包，解压后得到 `FFmpeg-9.0.2-prebuilt/<平台目录>/`、`README.md`、`LICENSE.txt`、`SHA256SUMS.txt`；
- `ffmpeg-9.0.2-prebuilt-<platform>.7z`：按平台单包（`win64`、`win32`、`winarm64`、`linux64`、`linux-arm64`、`linux-loongarch64`、`freebsd-x64`、`macos-x64`、`macos-arm64`、`android-arm64`）。

使用方式：解压后调用 `Load_ffmpeg('<解压目录>/<平台>')`，或把该平台目录中的 7 个动态库放到可执行文件同目录。`win64` 为 gyan.dev 官方完整构建（含 libx264 / libx265）；其余 9 个平台为 `--enable-gpl --enable-libx264` 自构建（静态链接 libx264，不含 libx265）。预编译库按 GPL v3 分发，详情与 SHA-256 校验值见包内 `README.md` 和 `SHA256SUMS.txt`。

### 最小接入

把 `source` 加入编译器的单元搜索路径（Delphi 的 Library Path 或 FPC 的 `-Fu`），在工程 `uses` 中引用需要的 `ZR.*` 单元即可：

```pascal
uses
  ZR.MemoryRaster, ZR.MemoryRaster.PNG, ZR.DrawEngine, ZR.Geometry2D;

var
  R: TMRaster;
begin
  R := TMRaster.Create;
  try
    R.LoadFromFile('input.png');
    R.SaveToJpegYCbCrFile('output.jpg', 85);
  finally
    R.Free;
  end;
end.
```

- 单元内部以 `{$I ZR.Define.inc}` 引入统一编译开关；`ZR.Define.inc` 同时支持 FPC（默认 objfpc，可切换 Delphi 模式）与 Delphi。
- Delphi 命令行示例（x64）：`dcc64 -NS"<Delphi 的 win64\release 库目录>" -NSSystem;Xml;Data;Winapi;System.Win;Vcl;FMX -U source -NU <dcu 输出目录> YourProject.dpr`。
- FPC 命令行示例：`fpc -Mdelphi -Fu source -Fi source -FU <单元输出目录> -FE <exe 输出目录> YourProject.lpr`。
- 图形界面后端：VCL 见 `ZR.DrawEngine.VCL`，FMX 见 `ZR.DrawEngine.FMX`、`ZR.DrawEngine.SlowFMX`、`ZR.DrawEngine.ControlBoxForFMX`，LCL 见 `ZR.DrawEngine.LCL.Control`、`ZR.DrawEngine.LCL.Image`。

## 构建与验证

本仓库源码由两条可复现流水线生成，原始输入公开在 [`source-data/`](source-data/README.md)：

1. **CodeBuilder**：按 `source-data/codebuilder/Z-Raster.code_cfg` 的 16 条规则从 Z 系母体当前代码导出 658 个文件（渲染、光栅、H.264、H.265、FFmpeg 及其最小依赖闭包，另含旧 demo 兼容单元）。
2. **PascalUnitRewriteTool（PRP）**：按 `source-data/pascal-unit-rewriter/job.json` 与 `Z-Raster_Model.OX2`，把导出的 `Z.*` 单元统一改写为 `ZR.*`（625 个文件改名，含 `.pas` / `.inc` / `.asm` / `.obj` / `.s` 等）。
3. **编译验证（本仓库当前版本实测）**：
   - Delphi 37.0 Win64 `dcc64`：432 个非界面核心单元 + 5 个 VCL/FMX 后端单元，冒烟工程一次编译通过（核心 763,385 行 / 25.3 秒；界面 395,312 行 / 15.4 秒）。
   - FPC 3.2.2 Win64（Delphi 模式）：432 个非界面核心单元编译通过（768,691 行 / 43.8 秒）；2 个 LCL 后端单元在 Lazarus LCL 下编译通过（367,577 行 / 21.9 秒）。
   - 以上均为**只编译、未运行**：没有启动图形界面，也没有运行示例或自检程序。

## 项目状态与边界

- 当前 `source/` 共 658 个文件，其中 441 个 `.pas` 单元、约 35.6 万行 Pascal 代码；`ZR.*` 命名空间 625 个文件，无 `Z.*` 旧名残留。
- 已验证：Windows x64 上 Delphi 37.0 与 FPC 3.2.2 的编译通过（范围见上）。
- 未实测：Linux / macOS / 移动平台，Delphi 旧版本（XE 系列等），FMX/VCL 后端在 FPC 下、LCL 后端在 Delphi 下的编译，以及任何运行期功能（绘制、解码、播放、FFmpeg 动态库加载等）。
- 旧 `Samples/` 与 `FFMPEGBuildeDone/` 已在本轮从仓库移除，FFmpeg 9.0.2 预编译动态库改为 GitHub Releases 附件（见上）；旧 `tools/` 为历史内容，原样保留，**未纳入本轮重新编译**。
- FFmpeg 绑定需要目标系统提供匹配的 FFmpeg 9.0.2 动态库（可直接使用 Releases 附件中的预编译库）；H.264 / H.265 编解码为纯 Pascal 实现，部分 SIMD 路径使用仓库内的 `.asm` / `.s` / `.obj`。

## 相关项目：Z 系音视频技术体系

本仓库是 Z 系音视频技术体系中的光栅与渲染底座，与以下仓库同属一个技术体系（代码上可独立使用，本仓库不强制依赖它们）：

- 应用框架：[Z-MediaKit](https://github.com/PassByYou888/Z-MediaKit)
- 基础视频支持库：[Z-H264](https://github.com/PassByYou888/Z-H264)、[Z-H265](https://github.com/PassByYou888/Z-H265)
- 基础音频支持库：[MiniAudioPortPascal](https://github.com/PassByYou888/MiniAudioPortPascal)、[Z-MP3](https://github.com/PassByYou888/Z-MP3)、[Z-AAC](https://github.com/PassByYou888/Z-AAC)、[Z-Flac](https://github.com/PassByYou888/Z-Flac)、[Z-Opus](https://github.com/PassByYou888/Z-Opus)
- 构建工具：[Z-PasMake](https://github.com/PassByYou888/Z-PasMake)

**本仓库在体系中的位置**：向下提供光栅容器、矢量光栅化、渲染引擎与内置 H.264/H.265 编解码，以及 FFmpeg 绑定，是上层媒体框架与视频支持库的图形数据底座。

## 第三方组件、许可与风险提示

- 仓库根目录 `LICENSE` 为 **GNU General Public License v3.0（GPL-3.0）**；再分发或修改需遵守其条款。
- `ZR.h264.*`、`ZR.h265.*` 包含针对 x64 的汇编 / SIMD 实现与查表数据，`ZR.FFMPEG.*` 是 FFmpeg 的动态绑定；相关第三方来源、许可与合规说明见 [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)。
- **H.264（AVC）与 H.265（HEVC）是受专利保护的视频编码标准**：商业分发编码器/解码器在部分国家和地区可能需要向专利池取得许可；HEVC 的专利许可情况尤为复杂。本仓库的 GPL-3.0 仅涉及著作权，不包含任何专利许可；商业使用前请自行评估。
- **FFmpeg** 以 LGPL/GPL 发布（取决于编译配置）：使用或分发 FFmpeg 动态库时须遵守其许可并保留相应声明。本仓库 Releases 附件中的 FFmpeg 9.0.2 预编译库按 GPL v3 分发，包内附 `LICENSE.txt`。
- 本仓库按“现状”提供，不附带任何明示或暗示担保。
- 本节不构成法律意见。

## 许可证

GNU General Public License v3.0，详见 [LICENSE](LICENSE)。

## 关于作者

作者：qq600585（老张）· 起始年份：2024 · 维护中。欢迎 Issue / PR；采用前请自行编译验证。

---

### 历史说明

本仓库原名 `zRasterization2`，于 2026-12 更名为 `Z-Raster` 并完成本轮基于母体当前代码的重新导出与 `ZR.*` 统一改写。旧版 README 中的版本说明（2024-07-08）已并入本文件的历史记录。