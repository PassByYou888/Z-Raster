# source-data — 可复现的构建与改写源头

本目录公开 `Z-Raster` 当前 `source/` 树所使用的原始输入，以及本轮在其上做的人工增补记录。**`source/` 已完成改名，不能把这里的配置原样重跑后直接覆盖 `source/`**；如需重跑，请先导出到独立的 staging 目录再对照。

## 文件说明

- `codebuilder/Z-Raster.code_cfg`：CodeBuilder 导出配置，共 16 条导出规则，从 Z 系母体当前代码导出 659 个文件到平铺的 `source\`（光栅、渲染、H.264、H.265、FFmpeg、基础闭包，以及旧 demo 兼容单元）。最后一条 `Rule_17`（`Index=16`）单独导出 `<core-lib>\Render\LCL_Opengl\Z.DrawEngine.LCL.OpenGL.pas`，对应本轮补齐的 LCL OpenGL 画布后端。
- `pascal-unit-rewriter/job.json`：PascalUnitRewriteTool CLI 任务单（schema `pascal-unit-rewrite/v1`），登记 626 个 Unit 改名 `Z.* → ZR.*`（原 625 个条目 + 本轮新增的 `Z.DrawEngine.LCL.OpenGL.pas` 条目），复用旧 ZR 模型的 139 条 Pattern 符号规则。
- `pascal-unit-rewriter/Z-Raster.OX2`：PRP 工作区文件（由 `job.json` 生成）。
- `pascal-unit-rewriter/Z-Raster_Model.OX2`：PRP 执行模型（由旧版 625 单元 `job.json` 生成，供 `PRP.exe -M:` 使用）。本轮新增的 OpenGL 条目尚未重新生成 OX2 模型，`ZR.DrawEngine.LCL.OpenGL.pas` 是复制后手工完成 `Z.`→`ZR.` 与嵌套类型适配的。

## 原始来源与绝对路径（仅构建记录）

- CodeBuilder 配置原始位于母体：`<core-lib>\zAI_Key\SourceCodeBuilderTool\Z-Raster.code_cfg`；本目录副本为实际执行的配置加上本轮追加的 `Rule_17`。
- `job.json` 中 `source` 字段指向 staging 导出目录：`<temp>\Z-Raster_build\out\source`。
- 导出规则涉及的母体目录（TestHost 环境 `<core-lib>` = `\\fileserver\CoreLibrary`）：`<core-lib>\Render`（含 DrawInterfaceInFMX / DrawInterfaceInVCL / LCLDrawEngineControl / LCLDrawEngineImage / LCL_Opengl / MiniAudio / SoundInterfaceInBass）、`<core-lib>\h264`、`<core-lib>\h265`、`<core-lib>\ffmpeg`、`<core-lib>` 根、`<core-lib>\ObjectData`、`<core-lib>\Learn`、`<core-lib>\Chinese`、`<core-lib>\zAI\zTranslate`。
- 工具路径：`<core-lib>\zAI_Key\SourceCodeBuilderTool\Win64\Release\SourceCodeBuilderTool.exe`、`<core-lib>\zAI\Binary\PascalRewriteModelCli.exe`、`<core-lib>\zAI\Binary\PRP.exe`。

## PRP 改写后的人工增补

1. `source/ZR.DrawEngine.LCL.OpenGL.pas`：从母体 `<core-lib>\Render\LCL_Opengl\Z.DrawEngine.LCL.OpenGL.pas` 引入，命名空间与嵌套类型改为 `ZR.*`，作为 LCL 的 OpenGL 画布后端，已被 19 台 LCL 演示中的 OpenGL 窗口使用。
2. `source/ZR.MemoryRaster.pas`：在 `TZR = TMZR` 旁补入 `TMRaster = TMZR`，在 `TFontZR` 类定义结束后补入 `TFontRaster = TFontZR`，用于兼容仍使用母体类型名的演示与调用代码；库内规范类型名仍为 `TMZR` / `TFontZR`。
3. `source-data/pascal-unit-rewriter/job.json`：登记 `Z.DrawEngine.LCL.OpenGL.pas` 条目，供下次重新生成 PRP 模型时纳入。

## 重跑前提

1. 母体目录与工具路径可用；建议把 `.code_cfg` 的 `Output_Path` 改到独立 staging 目录。
2. CodeBuilder：`SourceCodeBuilderTool.exe Z-Raster.code_cfg <out> --log <log>`，期望 `RESULT: SUCCESS`、`directives bad: 0`、`errors: 0`，导出 659 个文件（16 条规则）。
3. 生成 OX2：`PascalRewriteModelCli.exe build --spec job.json --workspace Z-Raster.OX2 --model Z-Raster_Model.OX2`，期望 `BUILD_OK`（`unit=626 pattern=139`）。
4. PRP：把 `<out>\source` 复制到干净的 `<work>\source`，执行 `PRP.exe -M:Z-Raster_Model.OX2 -D:<work>\source`（退出码固定为 1，日志末行应为 `done.`）。
5. 手工增补：按上一节在 `ZR.MemoryRaster.pas` 中补入 `TMRaster` / `TFontRaster` 兼容别名，并确认 `ZR.DrawEngine.LCL.OpenGL.pas` 的嵌套类型改写与当前版本一致。
6. 校验：`work\source` 应为 659 个文件、442 个 `.pas` 单元、626 个 `ZR.*` 文件、0 个 `Z.*` 文件；`ZR.Define.inc` 存在且无缺失 include。
7. 编译与运行验证：Delphi 37.0 `dcc64` 与 FPC 3.2.2（Delphi 模式）分别编译包含全部非界面单元的冒烟工程；LCL 单元需 Lazarus LCL 单元路径。本轮已在 FPC 3.2.2 下用 `demo\Build_Demos.ps1` 编译全部 19 台 LCL 演示并自动运行通过（详见 `demo/README.md`）；Delphi 侧仍只做编译烟测，未运行图形界面。

## 说明

- 139 条 Pattern 符号规则来自旧 `ZR_Model.OX2`（2024-07-08 模型导出），本轮沿用，使历史公开 API 的符号名保持稳定。
- 旧 demo 兼容单元（`Z.GBK*`、`Z.NLP.Tables`、`Z.MH*`、`Z.TextTable`、`Z.ZDB.FileIndexPackage_LIB`、`Z.ZDB2.Json`）用于让旧 `tools/`（以及已移除的历史 `Samples/` 工程）的单元名仍可解析；它们不属于光栅/渲染/编解码核心闭包。
- 构建记录中的原始绝对路径允许保留；根 README 与 `llms.txt` 不使用绝对盘符路径。