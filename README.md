# Z-Raster

> **Z 系开源项目导航**：本项目属于 Z 系开源生态。项目入口 [zpascal.net/](https://zpascal.net/) · 能力与下载总览 [zpascal.net](https://zpascal.net/) · 桌面工作台 [Z-Studio](https://zpascal.net/zstudio.html) · 开源主页 [GitHub @PassByYou888](https://github.com/PassByYou888) · 问题反馈 [Issues](https://github.com/PassByYou888/Z-Raster/issues)


> **开发理念：以人类为中心，借助 AI 的力量。** 老张的所有项目都坚持这一原则：离开 AI 之后，人类仍然可以胜任并接手现有的开发。例如，你现在使用一个仓库的代码继续开发，可以完全脱离 AI，依靠源码、文档和常规工程流程独立完成；AI 只是加速开发的力量，不是接手项目的门槛。

> 中文版：[README.md](README.md) | English version: [README_en.md](README_en.md)

**Z 系光栅与渲染引擎的独立化发行库：纯 Pascal（Object Pascal）实现的 `TMRaster` 光栅容器、Agg 抗锯齿光栅化器、内存图像编解码、2D/3D/图表/UI 渲染引擎，并内置 H.264 / H.265 编解码与 FFmpeg 绑定，统一 `ZR.*` 命名空间，兼容 Delphi 与 FPC，GPL-3.0 许可证。**

> **如果要下载 FFmpeg 9.0.2 预编译包，直接去 GitHub Releases 下载：<https://github.com/PassByYou888/Z-Raster/releases/tag/v1.0.0>。** 预编译动态库不放在源码树中。

---

## 这个仓库有什么用

- **光栅底座**：`ZR.MemoryRaster` 提供统一的 `TMRaster` 内存光栅、像素格式转换、字体与文本栅格化、几何绘制；`ZR.MemoryRaster.PNG` / `ZR.MemoryRaster.WEBP` / `ZR.MemoryRaster.JPEG.*` 提供内置编解码；`ZR.MemoryRaster.CVTOOL.*` 提供 60 余个图像处理与视觉算子（滤波、形态学、边缘、角点、特征匹配、光流、分割等）。
- **抗锯齿光栅化器**：`ZR.Agg.*` 是独立化的 Agg 风格 2D 矢量光栅化引擎（路径、裁剪、渐变、混合、扫描线、像素格式处理器等 134 个单元）。
- **渲染引擎**：`ZR.DrawEngine` 及其扩展覆盖 2D 渲染、`ZR.DrawEngine.Chart.*` / `ZR.DrawEngine.ScriptChart.*` 数据可视化图表、`ZR.DrawEngine.Coord3D` 三维坐标系、`ZR.DrawEngine.UI.*` 控件与窗口系统、`ZR.DrawEngine.H264` / `ZR.DrawEngine.H265` / `ZR.DrawEngine.Y4M` 视频帧渲染，以及 FMX / VCL / LCL 三种界面后端（LCL 含 OpenGL 画布后端 `ZR.DrawEngine.LCL.OpenGL`）。
- **视频编解码**：纯 Pascal 的 `ZR.h264.*`（解码器与编码器、Reader/Writer、帧与参数集）和 `ZR.h265.*`（HEVC 解码器与编码器、Reader/Writer）；`ZR.FFMPEG.*` 提供 FFmpeg 动态绑定（Reader / Writer / Player1~3 / Pusher / GPU / ExtractTool / DataMarshal），用于容器读写、硬件加速与流媒体推拉。
- **跨编译器、可裁剪**：全部 `source` 目录下单元均跨平台设计，特定平台后端在单元名或子目录标注 `FMX`、`VCL`、`LCL` 字样；可整体使用，也可按单元依赖裁剪。

### 适用场景

- 需要纯 Pascal、无外部运行时依赖的内存图像处理、栅格化与 2D/3D 矢量渲染。
- 在 Delphi（FMX / VCL）或 Lazarus/FPC（LCL）桌面程序中嵌入自绘控件与数据可视化图表。
- 需要把视频解码为光栅帧直接进入渲染管线，或用 FFmpeg 处理容器、播放与推流。
- 作为 Z 系音视频技术体系的基础层：为 Z-MediaKit、Z-H264、Z-H265 等仓库提供光栅、渲染与共享基础单元。
- 若需要图形界面应用框架或流媒体应用，本仓库不承担：前者可基于 `ZR.DrawEngine` 自建，后者可选用 Z-MediaKit。

---

## 演示：十九台可运行的 LCL 实验台

`demo/` 随仓库提供 19 台 Lazarus / Free Pascal（LCL）演示。它们已在本机（Windows x64，Lazarus + FPC 3.2.2）实际编译并全部自动运行通过，界面截图全部平铺在本文末尾的「演示截图」一节，每张图上方有一行说明。

- **渲染（8 台）**：`_217_PrimitiveLanguage` 基础绘图命令；`_219_VectorPaths` 路径描边与填充；`_225_UIPoster` 排版与渐变；`_226_PlasmaField` 逐像素等离子体场；`_234_WireframeTorus` 三维线框环面；`_267_ImageCodecQualityLab` 图像编解码质量对比；`_322_Coord3DLab` 三维坐标场景；`_333_Gallery` 图片控件缩放模式与缩略图浏览。
- **图表（3 台）**：`_280_Chart_Overview` 折线 / 面积 / 柱状 / 饼图；`_281_Chart_Trends` 趋势、缺口与堆叠；`_285_Chart_Dashboard` 十一块小图仪表盘。
- **图像处理（1 台）**：`_601_CvTool_Overview` 用真实图片展示 CVTOOL 的灰度、阈值、模糊、边缘、霍夫变换、轮廓与连通域等算子看板。
- **纯 Pascal H.264（3 台）**：`_001_H264_ReaderWriterLab` 读写与回放；`_002_H264_EncoderLab` 编码参数实验台；`_003_H264_DecoderLab` 解码选项实验台。
- **纯 Pascal H.265（3 台）**：`_001_H265_ReaderWriterLab` 读写与回放；`_002_H265_EncoderLab` 编码参数实验台；`_003_H265_DecoderLab` 解码选项与参数集检查。
- **FFmpeg 9.0.2 对比（1 台）**：`_900_FFmpegVsPascalCodec` 并排比较 libx264 / libx265 与纯 Pascal 编码器的码率、耗时与帧预览；运行前把 FFmpeg 9.0.2 的七个动态库放到 exe 同目录或加入 `PATH`（预编译包见上方 Releases）。

构建方法：在仓库根目录执行 `powershell -ExecutionPolicy Bypass -File demo\Build_Demos.ps1`；构建并自动运行全部演示加 `-Run`。每台演示的用途、点击路径、自动运行命令与实测结果见 [`demo/README.md`](demo/README.md)。构建产物写入 `demo/Binary` 与 `demo/Temp`，已被 `.gitignore` 忽略；`demo/screenshots` 是提交到仓库的 JPEG 截图。

---

## 下载 FFmpeg 9.0.2 预编译包

`ZR.FFMPEG.*` 绑定的是 **FFmpeg 9.0.2**（ABI 主版本：avutil 61 / avcodec 63 / avformat 63 / avfilter 12 / avdevice 63 / swscale 10 / swresample 7）。对应平台的预编译动态库不放入源码树。**如果要下载 FFmpeg 9.0.2 预编译包，直接去 GitHub Releases：<https://github.com/PassByYou888/Z-Raster/releases/tag/v1.0.0>。**

- `Z-Raster-FFmpeg-9.0.2-prebuilt.zip`：全部 10 个目标平台的总包，解压后得到 `FFmpeg-9.0.2-prebuilt/<平台目录>/`、`README.md`、`LICENSE.txt`、`SHA256SUMS.txt`；
- `ffmpeg-9.0.2-prebuilt-<platform>.7z`：按平台单包（`win64`、`win32`、`winarm64`、`linux64`、`linux-arm64`、`linux-loongarch64`、`freebsd-x64`、`macos-x64`、`macos-arm64`、`android-arm64`）。

使用方式：解压后调用 `Load_ffmpeg('<解压目录>/<平台>')`，或把该平台目录中的 7 个动态库放到可执行文件同目录。`win64` 为 gyan.dev 官方完整构建（含 libx264 / libx265）；其余 9 个平台为 `--enable-gpl --enable-libx264` 自构建（静态链接 libx264，不含 libx265）。预编译库按 GPL v3 分发，详情与 SHA-256 校验值见包内 `README.md` 和 `SHA256SUMS.txt`。仓库里的 `_900_FFmpegVsPascalCodec` 演示已经用这套 `win64` 动态库实际运行通过。

---

## 体系结构

- **基础闭包**：`ZR.Core`、`ZR.PascalStrings`、`ZR.MemoryStream`、`ZR.Geometry2D/3D`、`ZR.ListEngine`、`ZR.ZDB*`、`ZR.Learn.*` 等，提供内存管理、字符串、容器、几何、线性代数与统计的最小依赖闭包。
- **光栅容器与图像编解码**：`ZR.MemoryRaster`、`ZR.MemoryRaster.PNG/WEBP/JPEG.*`、`ZR.MemoryRaster.CVTOOL.*`，提供 `TMRaster`、像素格式、PNG/WEBP/JPEG 编解码与图像处理算子。
- **矢量光栅化**：`ZR.Agg.*`，包含路径、裁剪、扫描线、混合、渐变与像素格式处理器。
- **渲染引擎**：`ZR.DrawEngine*`、`ZR.DrawEngine.Chart.*`、`ZR.DrawEngine.UI.*`、`ZR.DrawEngine.Coord3D*`、`ZR.DrawEngine.FMX/VCL/LCL.*`（含 `ZR.DrawEngine.LCL.OpenGL`），负责 2D/3D 绘制、图表、UI 控件与平台后端。
- **视频编解码**：`ZR.h264.*`、`ZR.h265.*`、`ZR.DrawEngine.H264/H265/Y4M`，负责 H.264 / H.265 编解码与帧渲染桥接。
- **媒体容器与播放**：`ZR.FFMPEG.*`、`ZR.MiniAudio.*`、`ZR.Sound.Bass.API`，提供 FFmpeg 绑定、读取/写入/播放/推流/GPU 以及播放器和 MiniAudio 最小依赖。
- **旧 demo 兼容单元**：`ZR.GBK*`、`ZR.NLP.Tables`、`ZR.MH*`、`ZR.TextTable`、`ZR.ZDB.FileIndexPackage_LIB`、`ZR.ZDB2.Json`，仅用于旧 `tools/` 与历史示例工程的单元名兼容，光栅与渲染核心不依赖它们。

---

## 仓库结构与使用

- `source/` —— 全部 `ZR.*` 单元、`.inc`、`.asm/.s/.obj`、资源与字体（659 个文件）。
- `demo/` —— 19 台可运行的 LCL 演示（源码、公共外壳 `Common/`、构建脚本、`README.md` 与 `screenshots/` 截图）。
- `tools/` —— 旧版辅助工具（原样保留）。
- `source-data/` —— 可复现源头：CodeBuilder 配置、PRP 任务单与 OX2 模型、说明。
- `LICENSE` —— GPL-3.0；`THIRD_PARTY_NOTICES.md` —— 第三方组件与风险提示；`llms.txt` —— 面向大语言模型的仓库索引；`README.md` / `README_en.md` —— 中英文说明；`clear_with_dcu.bat` —— 清理脚本。

> 旧 `Samples/` 与 `FFMPEGBuildeDone/` 已从仓库移除；FFmpeg 预编译库改由 GitHub Releases 附件分发（见上文「下载 FFmpeg 9.0.2 预编译包」）。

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
- 图形界面后端：VCL 见 `ZR.DrawEngine.VCL`，FMX 见 `ZR.DrawEngine.FMX`、`ZR.DrawEngine.SlowFMX`、`ZR.DrawEngine.ControlBoxForFMX`，LCL 见 `ZR.DrawEngine.LCL.Control`、`ZR.DrawEngine.LCL.Image`、`ZR.DrawEngine.LCL.OpenGL`。

---

## 构建与验证

本仓库源码由两条可复现流水线生成，原始输入公开在 [`source-data/`](source-data/README.md)：

1. **CodeBuilder**：按 `source-data/codebuilder/Z-Raster.code_cfg` 的 16 条导出规则从 Z 系母体当前代码导出 659 个文件（渲染、光栅、H.264、H.265、FFmpeg 及其最小依赖闭包，另含旧 demo 兼容单元；最后一条 `Rule_17` 导出 `<core-lib>\Render\LCL_Opengl\Z.DrawEngine.LCL.OpenGL.pas`）。
2. **PascalUnitRewriteTool（PRP）**：按 `source-data/pascal-unit-rewriter/job.json` 与 `Z-Raster_Model.OX2`，把导出的 `Z.*` 单元统一改写为 `ZR.*`（`.pas` / `.inc` / `.asm` / `.obj` / `.s` 等）；任务单中的 `Z.DrawEngine.LCL.OpenGL.pas` 条目用于纳入新增的 LCL OpenGL 后端。改写完成后，在 `ZR.MemoryRaster.pas` 中人工补入 `TMRaster = TMZR` 与 `TFontRaster = TFontZR` 两个兼容别名，以兼容仍使用母体旧类型名的演示与调用方。
3. **编译与运行验证（本仓库当前版本实测，Windows x64）**：
   - Delphi 37.0 Win64 `dcc64`：432 个非界面核心单元 + 5 个 VCL/FMX 后端单元，冒烟工程一次编译通过（核心 763,385 行 / 25.3 秒；界面 395,312 行 / 15.4 秒）。
   - FPC 3.2.2 Win64（Delphi 模式）：432 个非界面核心单元编译通过（768,691 行 / 43.8 秒）；3 个 LCL 后端单元（`Control`、`Image`、`OpenGL`）在 Lazarus LCL 下随 19 台演示全部编译通过。
   - **19 台 LCL 演示全部编译并自动运行通过**：8 台渲染演示经 `--ui-shot`（Gallery 为 `--shot`）生成界面截图；3 台图表演示 `--auto=30` 通过；`_601_CvTool_Overview --selftest` 通过；H.264 三台自测分别为 51、91、48 项全部通过；H.265 三台自测分别为 55、153、25 项全部通过；`_900_FFmpegVsPascalCodec --auto` 加载 FFmpeg 9.0.2 win64 动态库并完成 libx264 / libx265 与纯 Pascal 对比。截图见文末与 [`demo/screenshots/`](demo/screenshots)，实测记录见 [`demo/README.md`](demo/README.md)。
   - Delphi 侧目前仍是**只编译、未运行图形界面**；运行验证在 Lazarus / FPC 3.2.2 LCL 下完成。

---

## 项目状态与边界

- 当前 `source/` 共 659 个文件，其中 442 个 `.pas` 单元、约 40.5 万行 Pascal 代码；`ZR.*` 命名空间 626 个文件，无 `Z.*` 旧名残留。
- 已验证：Windows x64 上 Delphi 37.0 与 FPC 3.2.2 的编译通过；FPC 3.2.2 下 19 台 LCL 演示（渲染、图表、CVTOOL、H.264、H.265、FFmpeg 对比）实际运行与自测通过（范围见上）。
- 未实测：Linux / macOS / 移动平台，Delphi 旧版本（XE 系列等），FMX/VCL 后端在 FPC 下、LCL 后端在 Delphi 下的编译，以及 Delphi 编译产物的运行期功能。
- 旧 `Samples/` 与 `FFMPEGBuildeDone/` 已从仓库移除，FFmpeg 9.0.2 预编译动态库改为 GitHub Releases 附件（见上）；旧 `tools/` 为历史内容，原样保留，**未纳入本轮重新编译**。
- FFmpeg 绑定需要目标系统提供匹配的 FFmpeg 9.0.2 动态库（直接下载 Releases 附件中的预编译库）；H.264 / H.265 编解码为纯 Pascal 实现，部分 SIMD 路径使用仓库内的 `.asm` / `.s` / `.obj`。

---

## 第三方组件、许可与风险提示

- 仓库根目录 `LICENSE` 为 **GNU General Public License v3.0 or later（GPL-3.0-or-later）**；再分发或修改需遵守其条款。
- `ZR.h264.*`、`ZR.h265.*` 包含针对 x64 的汇编 / SIMD 实现与查表数据，`ZR.FFMPEG.*` 是 FFmpeg 的动态绑定；相关第三方来源、许可与合规说明见 [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)。
- **OpenCV 归属（CVTool 60 单元）**：60 个 `ZR.MemoryRaster.CVTOOL.*` 单元中有 57 个文件头引用 OpenCV `modules/...` 路径或标注 `Ported from`；适用 OpenCV 4.x **Apache-2.0**（早期 3.x 为 BSD-3-Clause），需保留 OpenCV 版权、NOTICE、修改声明与许可全文（`LICENSES/Apache-2.0.txt` 已收录）。
- **随仓闭包中的其它第三方组件**：AGG 2.4 / AggPasMod（AGG 2.4 Public License）、IJG JPEG（IJG License，Thomas G. Lane）、pascal_jls（MIT）、CharLS（BSD-3-Clause）、libwebp 派生（BSD-3-Clause，Google）、JsonDataObjects（MIT，Andreas Hausladen）、mbed TLS Blowfish（Apache-2.0，ARM Limited）、MD5 汇编（Peter Sawatzki / Maxim Masiutin，MPL-2.0 或 LGPL-3.0-or-later）、Serpent 参考实现（上游未附明确许可文本，列为残余风险）、libopus 1.5.2 移植（BSD-3-Clause）与 miniaudio 上游（Unlicense/MIT-0）。
- **历史 AES / Int128**：`source/ZR.AES.pas` 与 `source/ZR.Int128.pas` 仍保留 EldoS / Alexander Ionov 与 eStreamSoftware/delphi-int128 的历史来源注释，尚未替换为洁净重写实现，列为残余许可风险。
- **H.264（AVC）与 H.265（HEVC）是受专利保护的视频编码标准**：商业分发编码器/解码器在部分国家和地区可能需要向专利池取得许可；HEVC 的专利许可情况尤为复杂。本仓库的 GPL-3.0 仅涉及著作权，不包含任何专利许可；商业使用前请自行评估。
- **FFmpeg** 以 LGPL/GPL 发布（取决于编译配置）：使用或分发 FFmpeg 动态库时须遵守其许可并保留相应声明。本仓库 Releases 附件中的 FFmpeg 9.0.2 预编译库按 GPL v3 分发，包内附 `LICENSE.txt`。
- 本仓库按“现状”提供，不附带任何明示或暗示担保。
- 本节不构成法律意见。

---

## 许可证

GNU General Public License v3.0，详见 [LICENSE](LICENSE)。

---

## 相关项目：Z 系音视频技术体系

本仓库是 Z 系音视频技术体系中的光栅与渲染底座，与以下仓库同属一个技术体系（代码上可独立使用，本仓库不强制依赖它们）：

- 应用框架：[Z-MediaKit](https://github.com/PassByYou888/Z-MediaKit)
- 基础视频支持库：[Z-H264](https://github.com/PassByYou888/Z-H264)、[Z-H265](https://github.com/PassByYou888/Z-H265)
- 基础音频支持库：[MiniAudioPortPascal](https://github.com/PassByYou888/MiniAudioPortPascal)、[Z-MP3](https://github.com/PassByYou888/Z-MP3)、[Z-AAC](https://github.com/PassByYou888/Z-AAC)、[Z-Flac](https://github.com/PassByYou888/Z-Flac)、[Z-Opus](https://github.com/PassByYou888/Z-Opus)
- 构建工具：[Z-PasMake](https://github.com/PassByYou888/Z-PasMake)

**本仓库在体系中的位置**：向下提供光栅容器、矢量光栅化、渲染引擎与内置 H.264/H.265 编解码，以及 FFmpeg 绑定，是上层媒体框架与视频支持库的图形数据底座。

---

## 技术体系构成

按项目源码文件归类：

- 渲染与图形体系（S09）
- 算法体系（S10）
- H.264 视频编解码体系（S13）
- H.265 / HEVC 视频编解码体系（S14）
- FFmpeg 与媒体播放体系（S15）
- 音频编解码与语音体系（S16）
- 对象数据与存储体系（S02）
- 基础库体系（S01）

---

## 代码量统计

- 代码行（非空、非注释）：550,368 行
- 物理行：700,144 行
- 代码文件：825 个
- 语言构成：Pascal 546,607 行（99.3%）；ASM 3,592 行（0.7%）；Shell/Bat/PS 169 行（0.0%）
- 统计口径：代码行为非空且非注释行，不统计二进制、窗体与工程描述文件。

---

## AI 重生成成本假设估算

> 说明：本仓库代码不一定是全部由 AI 生成，很多可能由人工编写；以下仅为“如果本项目全部代码由 AI 从零重新生成”的假设性估算，不代表实际发生费用。价格按 2026 年 12 月 API 标价（1 美元 ≈ 7.1 元人民币）；假设白天工作（不使用 DeepSeek 夜间空闲折扣），按统计学估算，平均每个项目会失败 3 次以上；这里按 3 次失败保守计算（1 次成功 + 3 次失败重试，共 4 次尝试），每轮尝试按源码 token 的输入 5 倍、输出 2 倍计算，不含缓存与 Batch 折扣。
>
> 所有项目都不是凭空造出来的，而是在反反复复的失败、跌倒与重试中不断尝试做出来的，这也是 AI 智能体开发项目的常态。在智能体与 AI 时代普及之前，作者经常推翻自己的设计与架构；每一次推翻都是一次进步，每一次推翻也都是从头再来。大家可以从 ZServer4D，以及从 ZNet 到 ZNetV2 等项目的演进中看到这种蛛丝马迹。

- 源码规模：约 6,618,229 tokens（按 3.34 字符/token 抽样换算）
- 假设 token 消耗：输入约 132,364,580 tokens、输出约 52,945,832 tokens
- DeepSeek（deepseek-v4-pro 白天价）：约 ¥2,621（$369）
- Claude（Claude Sonnet 5.5/5.6）：约 ¥5,639（$794）
- GPT（GPT-6.2 Sol）：约 ¥5,639（$794）

---

## 演示截图

以下 19 张截图全部由 `demo/` 中的实验台在 2026-12-21 于 Windows x64 / Lazarus + FPC 3.2.2 下实际运行生成，并以 JPEG 质量 50 保存为 `demo/screenshots/<工程名>.jpg`。每张图上方一行说明其对应的演示与重点。

**`_217_PrimitiveLanguage` — 基础绘图命令：线宽、旋转矩形、多边形、圆形与 Alpha 合成**

![_217_PrimitiveLanguage 基础绘图命令](demo/screenshots/_217_PrimitiveLanguage.jpg)

**`_219_VectorPaths` — 矢量路径：螺旋线、五角星与波形路径的描边和填充**

![_219_VectorPaths 矢量路径](demo/screenshots/_219_VectorPaths.jpg)

**`_225_UIPoster` — 排版与渐变：文字层级、状态条、装饰几何组成的海报页面**

![_225_UIPoster 排版海报](demo/screenshots/_225_UIPoster.jpg)

**`_226_PlasmaField` — 逐像素程序化渲染：四层正弦场合成等离子体纹理**

![_226_PlasmaField 等离子体场](demo/screenshots/_226_PlasmaField.jpg)

**`_234_WireframeTorus` — 三维线框环面的投影、旋转与缩放**

![_234_WireframeTorus 三维线框环面](demo/screenshots/_234_WireframeTorus.jpg)

**`_267_ImageCodecQualityLab` — PNG / JPEG / WEBP 图像编解码质量与块误差对比**

![_267_ImageCodecQualityLab 图像编解码质量实验台](demo/screenshots/_267_ImageCodecQualityLab.jpg)

**`_322_Coord3DLab` — 三维坐标系、网格平面、立方体与坐标轴投影**

![_322_Coord3DLab 三维坐标实验台](demo/screenshots/_322_Coord3DLab.jpg)

**`_333_Gallery` — 图片控件四种缩放模式、缩略图浏览与透明度调节**

![_333_Gallery 图片画廊](demo/screenshots/_333_Gallery.jpg)

**`_280_Chart_Overview` — 折线图、面积图、柱状图与饼图总览**

![_280_Chart_Overview 图表总览](demo/screenshots/_280_Chart_Overview.jpg)

**`_281_Chart_Trends` — 趋势线、缺口处理、堆叠面积与堆叠柱状图**

![_281_Chart_Trends 趋势图表](demo/screenshots/_281_Chart_Trends.jpg)

**`_285_Chart_Dashboard` — 十一块小图组成的图表仪表盘**

![_285_Chart_Dashboard 图表仪表盘](demo/screenshots/_285_Chart_Dashboard.jpg)

**`_601_CvTool_Overview` — CVTOOL 能力看板：灰度、阈值、模糊、Canny 边缘、霍夫变换、轮廓与连通域**

![_601_CvTool_Overview CVTOOL 能力看板](demo/screenshots/_601_CvTool_Overview.jpg)

**`_001_H264_ReaderWriterLab` — 纯 Pascal H.264 读写与回放（自测 51 项通过）**

![_001_H264_ReaderWriterLab H.264 读写实验台](demo/screenshots/_001_H264_ReaderWriterLab.jpg)

**`_002_H264_EncoderLab` — 纯 Pascal H.264 编码器参数实验台（自测 91 项通过）**

![_002_H264_EncoderLab H.264 编码实验台](demo/screenshots/_002_H264_EncoderLab.jpg)

**`_003_H264_DecoderLab` — 纯 Pascal H.264 解码选项实验台（自测 48 项通过）**

![_003_H264_DecoderLab H.264 解码实验台](demo/screenshots/_003_H264_DecoderLab.jpg)

**`_001_H265_ReaderWriterLab` — 纯 Pascal H.265 读写与回放（自测 55 项通过）**

![_001_H265_ReaderWriterLab H.265 读写实验台](demo/screenshots/_001_H265_ReaderWriterLab.jpg)

**`_002_H265_EncoderLab` — 纯 Pascal H.265 编码器参数实验台（自测 153 项通过）**

![_002_H265_EncoderLab H.265 编码实验台](demo/screenshots/_002_H265_EncoderLab.jpg)

**`_003_H265_DecoderLab` — 纯 Pascal H.265 解码与 SPS / VUI / PPS 检查（自测 25 项通过）**

![_003_H265_DecoderLab H.265 解码实验台](demo/screenshots/_003_H265_DecoderLab.jpg)

**`_900_FFmpegVsPascalCodec` — FFmpeg 9.0.2 libx264 / libx265 与纯 Pascal 编码器对比**

![_900_FFmpegVsPascalCodec FFmpeg 与纯 Pascal 编码器对比](demo/screenshots/_900_FFmpegVsPascalCodec.jpg)

---

## 授权与法律风险自评清单

> 本清单为工程自评，不构成法律意见，也不构成权利无瑕疵担保；使用或分发前请阅读根 `LICENSE`、`THIRD_PARTY_NOTICES.md` 与 `LICENSES/`。

- **根许可**：GPL-3.0（见根目录 `LICENSE`）；第三方组件保留其原许可，已尽量登记在 `THIRD_PARTY_NOTICES.md` 与 `LICENSES/`。
- **源码再分发**：保留根 `LICENSE`、版权声明、源文件头归属与第三方许可提示；修改第三方文件须保留原声明并注明修改。
- **二进制与模型分发**：随包附带本仓库的许可与第三方声明；若 Release 附件包含第三方库/模型，按上游要求附带其许可全文与归属。
- **商业/闭源分发**：GPL 代码及其衍生作品不得改为闭源专有许可；须按 GPL 提供对应源码并保留归属。第三方组件须逐项核对兼容性；未完成的以替换或取得授权为准。
- **专利与标准**：如涉及编解码、算法、模型或行业标准，仓库许可不授予专利许可，商业分发前自行做 FTO/专利评估。
- **无担保**：软件按“现状”提供，不附带适销性、特定用途适用性或不侵权担保，使用风险自担。
- **结论**：如不能接受上述任一残余风险，请先替换相关组件、取得授权或停止使用/分发。

## 关于作者

作者：qq600585（老张）· 起始年份：2024 · 维护中。欢迎 Issue / PR；采用前请自行编译验证。

---

### 历史说明

本仓库原名 `zRasterization2`，于 2026-12 更名为 `Z-Raster` 并完成本轮基于母体当前代码的重新导出与 `ZR.*` 统一改写。旧版 README 中的版本说明（2024-07-08）已并入本文件的历史记录。
