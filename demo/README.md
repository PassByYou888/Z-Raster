# demo — 十九台 Z-Raster 实验台（Lazarus / Free Pascal）

这十九台演示覆盖 Z-Raster 的四个主要方向：`ZR.DrawEngine` 渲染、Chart 图表、CVTOOL 图像处理，以及 H.264 / H.265 / FFmpeg 9.0.2 编码链路。所有工程只依赖仓库内的 `..\source` 与 `demo\Common`，使用 Lazarus / FPC（LCL）构建，不需要额外的第三方组件库；其中渲染、图表、CVTOOL 与 FFmpeg 实验台使用 Lazarus 自带包 `LazOpenGLContext` 提供 OpenGL 画布。

所有窗口的正文不小于 12pt，并且在窗口内写明用途与点击路径。每台演示都支持无人值守运行：自动执行自测或截图后退出，输出写到可执行文件同目录，文件名以工程名开头。

## 构建

在仓库根目录执行：

```powershell
powershell -ExecutionPolicy Bypass -File demo\Build_Demos.ps1
```

脚本会依次调用 `lazbuild` 构建十九个 `.lpi` 工程，把中间单元输出到 `demo\Temp\lib\shared`，把可执行文件输出到 `demo\Binary`，并把 CVTOOL 所需的真实图片素材复制到 `demo\Binary`。`demo\Binary` 与 `demo\Temp` 都是构建产物目录，不纳入版本管理，`.gitignore` 已忽略。在构建命令后追加 `-Run` 可在构建完成后调用 `demo\Run_Demos.ps1` 自动运行全部十九台演示；FFmpeg 对比实验台需要先设置环境变量 `FFMPEG_PREBUILT_WIN64` 指向解压后的 FFmpeg 9.0.2 `win64` 目录（或已加入 `PATH`）。

也可以单独构建某一台：

```powershell
lazbuild demo\_217_PrimitiveLanguage\_217_PrimitiveLanguage.lpi
```

`demo\pmmake.pms` 提供等价的 pmmake 描述，供统一流水线使用；没有安装 pmmake 时直接运行上面的 PowerShell 脚本即可。

## 目录说明

- `Build_Demos.ps1`：十九台演示的统一构建脚本（自动复制 CVTOOL 素材）。
- `Run_Demos.ps1`：按各台的自动化参数依次运行并检查退出码（FFmpeg 演示前把 `-FfmpegDir` 或 `FFMPEG_PREBUILT_WIN64` 加入 `PATH`）。
- `pmmake.pms`：pmmake 工程描述。
- `Common/`：四套演示共用的界面与自动化外壳，包含 `RenderDemo.*`、`ZUIDemo.*`、`ChartDemo.*`、`CvToolDemo.*`、`_FFMPEG_Host.pas` / `_FFMPEG_Kit.pas`。
- `screenshots/`：十九张 JPEG（质量 50）界面截图，全部由对应实验台的自动运行生成；PNG 原图位于 `demo\Binary\<工程名>_screen.png`，不提交。
- `_217_PrimitiveLanguage/` 到 `_333_Gallery/`：八台渲染实验台。
- `_280_Chart_Overview/` 到 `_285_Chart_Dashboard/`：三台图表演示。
- `_601_CvTool_Overview/`：CVTOOL 图像处理能力总览；`cvtool_lena.png` 与 `cvtool_shapes.png` 是复制到可执行文件旁的真实测试素材。
- `_001_H264_ReaderWriterLab/` 到 `_003_H264_DecoderLab/`：三台纯 Pascal H.264 实验台。
- `_001_H265_ReaderWriterLab/` 到 `_003_H265_DecoderLab/`：三台纯 Pascal H.265 实验台。
- `_900_FFmpegVsPascalCodec/`：FFmpeg 9.0.2 与纯 Pascal 编码器对比实验台；运行前需要把 FFmpeg 9.0.2 的七个动态库放到可执行文件同目录或加入 `PATH`（预编译包从仓库 Releases 下载）。

## 渲染实验台（ZR.DrawEngine / ZR.MemoryRaster）

- **`_217_PrimitiveLanguage`**
  - 用途：演示 `ZR.DrawEngine` 的基础绘图命令，包括线宽、旋转矩形、填充多边形、圆形与 Alpha 合成。
  - 点击路径：拖动右侧 `STROKE`、`SPIN`、`ALPHA` 滑块 → 观察左侧画布实时变化 → `SNAPSHOT` 保存静态图，`RESET` 恢复默认参数。
  - 自动运行：`_217_PrimitiveLanguage.exe --ui-shot`；实测 `exit=0`，生成 1742×777 截图（2026-12-21，FPC 3.2.2 Win64）。

- **`_219_VectorPaths`**
  - 用途：演示折线、闭合填充、贝塞尔曲线与虚线路径的描边、填充和变换。
  - 点击路径：拖动 `SPIRAL`、`STARSPIN`、`WAVE` 滑块 → 观察螺旋线、五角星与波形路径 → `SNAPSHOT` / `RESET`。
  - 自动运行：`_219_VectorPaths.exe --ui-shot`；实测 `exit=0`，生成 1960×900 截图。

- **`_225_UIPoster`**
  - 用途：演示 DrawEngine 的排版、渐变背景、文字层级、状态条与装饰几何图形组合成的海报页面。
  - 点击路径：拖动右侧参数滑块 → 观察页面元素更新 → `SNAPSHOT` / `RESET`。
  - 自动运行：`_225_UIPoster.exe --ui-shot`；实测 `exit=0`，生成 1960×900 截图。

- **`_226_PlasmaField`**
  - 用途：演示逐像素程序化渲染：四层正弦场合成等离子体纹理，并映射到青金洋红色带。
  - 点击路径：拖动 `FREQ`、`FLOW`、`PALETTE`、`TIME SCALE` 滑块 → 观察 1280×720 纹理实时更新 → `SNAPSHOT` / `RESET`。
  - 自动运行：`_226_PlasmaField.exe --ui-shot`；实测 `exit=0`，生成 1960×900 截图。

- **`_234_WireframeTorus`**
  - 用途：演示三维线框环面的投影、旋转与缩放。
  - 点击路径：拖动右侧旋转/缩放参数滑块 → 观察线框环面变化 → `SNAPSHOT` / `RESET`。
  - 自动运行：`_234_WireframeTorus.exe --ui-shot`；实测 `exit=0`，生成 1960×900 截图。

- **`_267_ImageCodecQualityLab`**
  - 用途：演示 PNG / JPEG / WEBP 图像编解码质量对比，包括原图、不同质量结果与块误差图。
  - 点击路径：调整质量与格式参数 → 观察四宫格对比图 → `SNAPSHOT` / `RESET`。
  - 自动运行：`_267_ImageCodecQualityLab.exe --ui-shot`；实测 `exit=0`，生成 1960×900 截图。

- **`_322_Coord3DLab`**
  - 用途：演示三维坐标系、网格平面、立方体与坐标轴投影。
  - 点击路径：拖动右侧视角参数滑块 → 观察三维坐标场景旋转 → `SNAPSHOT` / `RESET`。
  - 自动运行：`_322_Coord3DLab.exe --ui-shot`；实测 `exit=0`，生成 1960×900 截图。

- **`_333_Gallery`**
  - 用途：演示 `ZR.DrawEngine.UI.Image` 的图片控件：Fit / Fill / Stretch / Tile 四种填充模式、缩略图点击、共享图片缓存与透明度调节。
  - 点击路径：点击左侧缩略图 → 用 `PREV` / `NEXT` 翻页 → 切换 `fit` 下拉框 → 拖动 Alpha 滑块。
  - 自动运行：`_333_Gallery.exe --shot <输出.png> --size 1600x900`；实测 `exit=0`，生成 1600×900 截图。

## 图表演示（ZR.DrawEngine.Chart / ScriptChart）

- **`_280_Chart_Overview`**
  - 用途：展示折线图、面积图、柱状图与饼图四种核心图表类型。
  - 点击路径：按 `T` / `Shift+T` 切换主题 → `R` 切换光栅路径 → `H` 切换硬件路径 → `S` 立即截图 → `ESC` 退出。
  - 自动运行：`_280_Chart_Overview.exe --auto=30`；实测 `ok=true`，生成 1440×900 截图。

- **`_281_Chart_Trends`**
  - 用途：展示趋势线、缺口处理、堆叠面积与堆叠柱状图等趋势类图表。
  - 点击路径：`T` / `Shift+T` 切换主题 → `R` / `H` 切换渲染路径 → `S` 截图 → `ESC` 退出。
  - 自动运行：`_281_Chart_Trends.exe --auto=30`；实测 `ok=true`，生成 1440×900 截图。

- **`_285_Chart_Dashboard`**
  - 用途：展示由十一块小图组成的图表仪表盘，涵盖面积、柱状、折线、饼图、散点、K 线、热力图等。
  - 点击路径：`T` / `Shift+T` 切换主题 → `R` / `H` 切换渲染路径 → `S` 截图 → `ESC` 退出。
  - 自动运行：`_285_Chart_Dashboard.exe --auto=30`；实测 `ok=true`，生成 1440×900 截图。

## CVTOOL 图像处理实验台

- **`_601_CvTool_Overview`**
  - 用途：用一块可滚动能力板展示 `ZR.MemoryRaster.CVTOOL.*` 的主要图像处理与视觉算子，包括灰度化、阈值、模糊、Canny 边缘、霍夫变换、轮廓、连通域、形态学与颜色空间示例，并显示每项耗时。
  - 点击路径：滚动能力板查看各算法卡片；`--selftest` 自动构建完整能力板并校验所有卡片。
  - 自动运行：`_601_CvTool_Overview.exe --selftest`；实测 `result=PASS`，生成 1460×980 截图与完整 board 图。运行时需要可执行文件同目录存在 `_601_CvTool_Overview_lena.png` 与 `_601_CvTool_Overview_shapes.png`（构建脚本会自动复制）。

## H.264 / H.265 编解码实验台（纯 Pascal）

- **`_001_H264_ReaderWriterLab`**
  - 用途：演示纯 Pascal H.264 编码、解码、Reader / Writer 读写与码流回放验证。
  - 点击路径：`Encode sample` → `Decode` → `Play` / `Stop` → `Self test` 自动检查并输出结果。
  - 自动运行：`_001_H264_ReaderWriterLab.exe -auto`；实测 51 项通过、0 失败，生成 1180×760 截图与 `_encoded.h264`。

- **`_002_H264_EncoderLab`**
  - 用途：调节纯 Pascal H.264 Baseline 编码器的参数（GOP、QP、子像素、参考帧、环路滤波、线程等）并编码测试片段。
  - 点击路径：修改左侧参数 → `Encode clip` → `Decode + verify` → `Self test`。
  - 自动运行：`_002_H264_EncoderLab.exe -auto`；实测 91 项通过、0 失败，生成 1360×820 截图。

- **`_003_H264_DecoderLab`**
  - 用途：演示纯 Pascal H.264 解码器的缩放、精确跳帧、零拷贝输出、环路滤波等选项。
  - 点击路径：`Generate sample` → 调整解码选项 → `Decode sample` → `Self test`。
  - 自动运行：`_003_H264_DecoderLab.exe -auto`；实测 48 项通过、0 失败，生成 1360×840 截图。

- **`_001_H265_ReaderWriterLab`**
  - 用途：演示纯 Pascal H.265 / HEVC 编码、解码、Reader / Writer 读写与码流回放验证。
  - 点击路径：`Encode sample` → `Decode` → `Play` / `Stop` → `Self test` 自动检查并输出结果。
  - 自动运行：`_001_H265_ReaderWriterLab.exe -auto`；实测 55 项通过、0 失败，生成 1180×760 截图与 `_encoded.h265`。

- **`_002_H265_EncoderLab`**
  - 用途：调节纯 Pascal H.265 Intra 编码器的 CTU 深度、QP、SAO、去块滤波与参考参数并编码测试片段。
  - 点击路径：修改左侧参数 → `Encode clip` → `Self test`。
  - 自动运行：`_002_H265_EncoderLab.exe -auto`；实测 153 项通过、0 失败，生成 1360×820 截图。

- **`_003_H265_DecoderLab`**
  - 用途：演示纯 Pascal H.265 解码选项与 SPS / VUI / PPS 解析检查。
  - 点击路径：`Generate sample` → 调整解码选项 → `Decode sample` → `Self test`。
  - 自动运行：`_003_H265_DecoderLab.exe -auto`；实测 25 项通过、0 失败，生成 1360×840 截图。

## FFmpeg 9.0.2 对比实验台

- **`_900_FFmpegVsPascalCodec`**
  - 用途：在同一画布中并排比较 FFmpeg 9.0.2（libx264 / libx265）与仓库内置纯 Pascal H.264 / H.265 编码器的码率、字节数、编码与解码耗时，并显示帧预览。
  - 点击路径：`RUN` 执行全部对照通道；`--auto` 自动运行并输出对照 PNG 与运行日志；`--ui-shot=<file>` 只输出当前界面静帧。
  - 运行前提：需要 FFmpeg 9.0.2 的七个动态库（`avutil-61`、`avcodec-63`、`avformat-63`、`avfilter-12`、`avdevice-63`、`swscale-10`、`swresample-7`）位于 `PATH` 或可执行文件同目录。预编译包请从 [GitHub Releases v1.0.0](https://github.com/PassByYou888/Z-Raster/releases/tag/v1.0.0) 下载。
  - 自动运行：`_900_FFmpegVsPascalCodec.exe --auto`；实测 `exit=0`，生成 1600×900 截图与 4 张自动帧，libx264 / libx265 与纯 Pascal 编码通道全部完成。

## 截图来源说明

`demo\screenshots\` 下的十九张 JPEG 不是手工绘制，也不是外部图库素材：它们全部由上述 demo 在 2026-12-21 于 Windows x64 / FPC 3.2.2 下实际编译并自动运行后生成，先写入可执行文件同目录的 `*_screen.png`，再用 Z-Raster 自身的 `ZR.MemoryRaster` 加载并以 JPEG 质量 50 保存，确保文档里的图片与当前源码运行结果一致。