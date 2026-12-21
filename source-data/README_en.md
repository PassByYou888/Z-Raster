# source-data — reproducible build and rewrite inputs

This directory publishes the raw inputs used to produce the current `source/` tree of `Z-Raster`, together with a record of the manual additions made on top of this revision. **`source/` has already been renamed; do not re-run these inputs straight onto `source/`** — export to a separate staging directory first and compare.

## Files

- `codebuilder/Z-Raster.code_cfg` — CodeBuilder export config with 16 export rules, exporting 659 files from the current Z mother code base into a flat `source\` directory (raster, render, H.264, H.265, FFmpeg, base closure, and legacy demo-compatibility units). The final entry, `Rule_17` (`Index=16`), exports `<core-lib>\Render\LCL_Opengl\Z.DrawEngine.LCL.OpenGL.pas` for the LCL OpenGL canvas backend added in this revision.
- `pascal-unit-rewriter/job.json` — PascalUnitRewriteTool CLI job (schema `pascal-unit-rewrite/v1`): 626 unit renames `Z.* → ZR.*` (the original 625 entries plus the new `Z.DrawEngine.LCL.OpenGL.pas` entry), reusing 139 pattern symbol rules from the old ZR model.
- `pascal-unit-rewriter/Z-Raster.OX2` — PRP workspace file (generated from `job.json`).
- `pascal-unit-rewriter/Z-Raster_Model.OX2` — PRP execution model (generated from the earlier 625-unit `job.json`; passed to `PRP.exe -M:`). The OX2 model has not been regenerated for the new OpenGL entry; `ZR.DrawEngine.LCL.OpenGL.pas` was copied and manually adapted for `Z.`→`ZR.` and its nested types.

## Original sources and absolute paths (build record only)

- The CodeBuilder config lives in the mother tree at `<core-lib>\zAI_Key\SourceCodeBuilderTool\Z-Raster.code_cfg`; the copy here is the version actually executed plus the `Rule_17` entry added in this revision.
- `job.json` points its `source` field at the staging export directory `<temp>\Z-Raster_build\out\source`.
- Mother directories referenced by the export rules (`<core-lib>` on TestHost hosts = `\\fileserver\CoreLibrary`): `<core-lib>\Render` (including DrawInterfaceInFMX, DrawInterfaceInVCL, LCLDrawEngineControl, LCLDrawEngineImage, LCL_Opengl, MiniAudio, SoundInterfaceInBass), `<core-lib>\h264`, `<core-lib>\h265`, `<core-lib>\ffmpeg`, the `<core-lib>` root, `<core-lib>\ObjectData`, `<core-lib>\Learn`, `<core-lib>\Chinese`, `<core-lib>\zAI\zTranslate`.
- Tools: `<core-lib>\zAI_Key\SourceCodeBuilderTool\Win64\Release\SourceCodeBuilderTool.exe`, `<core-lib>\zAI\Binary\PascalRewriteModelCli.exe`, `<core-lib>\zAI\Binary\PRP.exe`.

## Manual additions after the PRP rewrite

1. `source/ZR.DrawEngine.LCL.OpenGL.pas`: imported from the mother tree `<core-lib>\Render\LCL_Opengl\Z.DrawEngine.LCL.OpenGL.pas`, with namespace and nested types adapted to `ZR.*`; it serves as the LCL OpenGL canvas backend and is used by the OpenGL windows of the 19 LCL demos.
2. `source/ZR.MemoryRaster.pas`: added `TMRaster = TMZR` next to `TZR = TMZR`, and `TFontRaster = TFontZR` after the `TFontZR` class definition, so demos and callers that still use the mother-code type names keep compiling; the canonical library names remain `TMZR` / `TFontZR`.
3. `source-data/pascal-unit-rewriter/job.json`: registered the `Z.DrawEngine.LCL.OpenGL.pas` entry so a future PRP model rebuild includes it.

## Prerequisites for re-running

1. Mother directories and tool paths must be reachable; point the config's `Output_Path` at an isolated staging directory.
2. CodeBuilder: `SourceCodeBuilderTool.exe Z-Raster.code_cfg <out> --log <log>`; expect `RESULT: SUCCESS`, `directives bad: 0`, `errors: 0`, and 659 exported files (16 rules).
3. Build OX2: `PascalRewriteModelCli.exe build --spec job.json --workspace Z-Raster.OX2 --model Z-Raster_Model.OX2`; expect `BUILD_OK` (`unit=626 pattern=139`).
4. PRP: copy `<out>\source` to a clean `<work>\source`, then run `PRP.exe -M:Z-Raster_Model.OX2 -D:<work>\source` (exit code is always 1; the log should end with `done.`).
5. Manual additions: apply the `TMRaster` / `TFontRaster` compatibility aliases in `ZR.MemoryRaster.pas` as described above, and confirm `ZR.DrawEngine.LCL.OpenGL.pas` matches the current nested-type adaptation.
6. Check: `work\source` must contain 659 files, 442 `.pas` units, 626 `ZR.*` files and 0 `Z.*` files; `ZR.Define.inc` must exist and no include may be missing.
7. Compile and run checks: build smoke projects with Delphi 37.0 `dcc64` and FPC 3.2.2 (Delphi mode) covering all non-GUI units; LCL units need the Lazarus LCL unit paths. In this revision all 19 LCL demos were built with `demo\Build_Demos.ps1` and auto-run to completion under FPC 3.2.2 (see `demo/README.md`); Delphi remains compile-only, with no GUI launched.

## Notes

- The 139 pattern symbol rules come from the old `ZR_Model.OX2` (exported 2024-07-08) and are reused so historical public API symbols keep their names.
- The legacy demo-compatibility units (`Z.GBK*`, `Z.NLP.Tables`, `Z.MH*`, `Z.TextTable`, `Z.ZDB.FileIndexPackage_LIB`, `Z.ZDB2.Json`) keep unit names resolvable for the old `tools/` (and for the removed historical `Samples/` projects); they are not part of the raster/render/codec core closure.
- Absolute paths are allowed in this build record; the root README and `llms.txt` never use drive-letter paths.