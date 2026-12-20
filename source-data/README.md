# source-data — 可复现的构建与改写源头

本目录公开 `Z-Raster` 当前 `source/` 树所实际使用的原始输入。**`source/` 已完成改名，不能把这里的配置原样重跑后直接覆盖 `source/`**；如需重跑，请先导出到独立的 staging 目录再对照。

## 文件说明

| 文件 | 作用 |
|---|---|
| `codebuilder/Z-Raster.code_cfg` | CodeBuilder 导出配置：16 条规则，从 Z 系母体当前代码导出 658 个文件到平铺的 `source\`（光栅、渲染、H.264、H.265、FFmpeg、基础闭包，以及旧 demo 兼容单元） |
| `pascal-unit-rewriter/job.json` | PascalUnitRewriteTool CLI 任务单（schema `pascal-unit-rewrite/v1`）：625 个 Unit 改名 `Z.* → ZR.*`，复用旧 ZR 模型的 139 条 Pattern 符号规则 |
| `pascal-unit-rewriter/Z-Raster.OX2` | PRP 工作区文件（由 `job.json` 生成） |
| `pascal-unit-rewriter/Z-Raster_Model.OX2` | PRP 执行模型（由 `job.json` 生成，供 `PRP.exe -M:` 使用） |

## 原始来源与绝对路径（仅构建记录）

- CodeBuilder 配置原始位于母体：`X:\zAI_Key\SourceCodeBuilderTool\Z-Raster.code_cfg`；本目录副本为实际执行版本。
- `job.json` 中 `source` 字段指向 staging 导出目录：`C:\Temp\Z-Raster_build\out\source`。
- 导出规则涉及的母体目录（AIBASE 环境 `X:` = `\\hpc888\CoreLibrary`）：`X:\Render`（含 DrawInterfaceInFMX / DrawInterfaceInVCL / LCLDrawEngineControl / LCLDrawEngineImage / MiniAudio / SoundInterfaceInBass）、`X:\h264`、`X:\h265`、`X:\ffmpeg`、`X:\` 根、`X:\ObjectData`、`X:\Learn`、`X:\Chinese`、`X:\zAI\zTranslate`。
- 工具路径：`X:\zAI_Key\SourceCodeBuilderTool\Win64\Release\SourceCodeBuilderTool.exe`、`X:\zAI\Binary\PascalRewriteModelCli.exe`、`X:\zAI\Binary\PRP.exe`。

## 重跑前提

1. 母体目录与工具路径可用；建议把 `.code_cfg` 的 `Output_Path` 改到独立 staging 目录。
2. CodeBuilder：`SourceCodeBuilderTool.exe Z-Raster.code_cfg <out> --log <log>`，期望 `RESULT: SUCCESS`、`directives bad: 0`、`errors: 0`，导出 658 个文件。
3. 生成 OX2：`PascalRewriteModelCli.exe build --spec job.json --workspace Z-Raster.OX2 --model Z-Raster_Model.OX2`，期望 `BUILD_OK`（`define=625 unit=625 pattern=139`）。
4. PRP：把 `<out>\source` 复制到干净的 `<work>\source`，执行 `PRP.exe -M:Z-Raster_Model.OX2 -D:<work>\source`（退出码固定为 1，日志末行应为 `done.`）。
5. 校验：`work\source` 应为 658 个文件、625 个 `ZR.*` 文件、0 个 `Z.*` 文件；`ZR.Define.inc` 存在且无缺失 include。
6. 编译验证：Delphi 37.0 `dcc64` 与 FPC 3.2.2（Delphi 模式）分别编译包含全部非界面单元的冒烟工程；LCL 单元需 Lazarus LCL 单元路径。本仓库仅做编译烟测，未运行任何程序。

## 说明

- 139 条 Pattern 符号规则来自旧 `ZR_Model.OX2`（2024-07-08 模型导出），本轮沿用，使历史公开 API 的符号名保持稳定。
- 旧 demo 兼容单元（`Z.GBK*`、`Z.NLP.Tables`、`Z.MH*`、`Z.TextTable`、`Z.ZDB.FileIndexPackage_LIB`、`Z.ZDB2.Json`）用于让旧 `tools/`（以及已移除的历史 `Samples/` 工程）的单元名仍可解析；它们不属于光栅/渲染/编解码核心闭包。
- 构建记录中的原始绝对路径允许保留；根 README 与 `llms.txt` 不使用绝对盘符路径。