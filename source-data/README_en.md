# source-data — reproducible build and rewrite inputs

This directory publishes the actual raw inputs used to produce the current `source/` tree of `Z-Raster`. **`source/` has already been renamed; do not re-run these inputs straight onto `source/`** — export to a separate staging directory first and compare.

## Files

| File | Purpose |
|---|---|
| `codebuilder/Z-Raster.code_cfg` | CodeBuilder export config: 16 rules exporting 658 files from the current Z mother code base into a flat `source\` directory (raster, render, H.264, H.265, FFmpeg, base closure, and legacy demo-compatibility units) |
| `pascal-unit-rewriter/job.json` | PascalUnitRewriteTool CLI job (schema `pascal-unit-rewrite/v1`): 625 unit renames `Z.* → ZR.*`, reusing 139 pattern symbol rules from the old ZR model |
| `pascal-unit-rewriter/Z-Raster.OX2` | PRP workspace file (generated from `job.json`) |
| `pascal-unit-rewriter/Z-Raster_Model.OX2` | PRP execution model (generated from `job.json`; passed to `PRP.exe -M:`) |

## Original sources and absolute paths (build record only)

- The CodeBuilder config lives in the mother tree at `X:\zAI_Key\SourceCodeBuilderTool\Z-Raster.code_cfg`; the copy here is the version actually executed.
- `job.json` points its `source` field at the staging export directory `C:\Temp\Z-Raster_build\out\source`.
- Mother directories referenced by the export rules (`X:` on AIBASE hosts = `\\hpc888\CoreLibrary`): `X:\Render` (including DrawInterfaceInFMX, DrawInterfaceInVCL, LCLDrawEngineControl, LCLDrawEngineImage, MiniAudio, SoundInterfaceInBass), `X:\h264`, `X:\h265`, `X:\ffmpeg`, the `X:\` root, `X:\ObjectData`, `X:\Learn`, `X:\Chinese`, `X:\zAI\zTranslate`.
- Tools: `X:\zAI_Key\SourceCodeBuilderTool\Win64\Release\SourceCodeBuilderTool.exe`, `X:\zAI\Binary\PascalRewriteModelCli.exe`, `X:\zAI\Binary\PRP.exe`.

## Prerequisites for re-running

1. Mother directories and tool paths must be reachable; point the config's `Output_Path` at an isolated staging directory.
2. CodeBuilder: `SourceCodeBuilderTool.exe Z-Raster.code_cfg <out> --log <log>`; expect `RESULT: SUCCESS`, `directives bad: 0`, `errors: 0`, and 658 exported files.
3. Build OX2: `PascalRewriteModelCli.exe build --spec job.json --workspace Z-Raster.OX2 --model Z-Raster_Model.OX2`; expect `BUILD_OK` (`define=625 unit=625 pattern=139`).
4. PRP: copy `<out>\source` to a clean `<work>\source`, then run `PRP.exe -M:Z-Raster_Model.OX2 -D:<work>\source` (exit code is always 1; the log should end with `done.`).
5. Check: `work\source` must contain 658 files, 625 `ZR.*` files, 0 `Z.*` files; `ZR.Define.inc` must exist and no include may be missing.
6. Compile check: build smoke projects with Delphi 37.0 `dcc64` and FPC 3.2.2 (Delphi mode) covering all non-GUI units; LCL units need the Lazarus LCL unit paths. Compile-only — no program is run.

## Notes

- The 139 pattern symbol rules come from the old `ZR_Model.OX2` (exported 2024-07-08) and are reused so historical public API symbols keep their names.
- The legacy demo-compatibility units (`Z.GBK*`, `Z.NLP.Tables`, `Z.MH*`, `Z.TextTable`, `Z.ZDB.FileIndexPackage_LIB`, `Z.ZDB2.Json`) keep unit names resolvable for the old `tools/` (and for the removed historical `Samples/` projects); they are not part of the raster/render/codec core closure.
- Absolute paths are allowed in this build record; the root README and `llms.txt` never use drive-letter paths.