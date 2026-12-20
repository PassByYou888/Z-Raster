# Z-Raster

> Chinese version: [README.md](README.md) | English version: [README_en.md](README_en.md)

**The standalone raster and rendering-engine library of the Z family: a pure Pascal (Object Pascal) stack built around the `TMRaster` raster container, an Agg-style anti-aliased rasterizer, in-memory image codecs, 2D/3D/chart/UI rendering engines, built-in H.264 / H.265 codecs and FFmpeg bindings — unified under the `ZR.*` namespace, compatible with Delphi and FPC, GPL-3.0 licensed.**

## What this repository is for

- **Raster foundation**: `ZR.MemoryRaster` provides the unified `TMRaster` in-memory raster, pixel-format conversion, font and text rasterization, and geometry drawing; `ZR.MemoryRaster.PNG` / `ZR.MemoryRaster.WEBP` / `ZR.MemoryRaster.JPEG.*` provide built-in codecs; `ZR.MemoryRaster.CVTOOL.*` provides 60+ image-processing and vision operators (filters, morphology, edges, corners, feature matching, optical flow, segmentation, and more).
- **Anti-aliased rasterizer**: `ZR.Agg.*` is a standalone Agg-style 2D vector rasterizer (paths, clipping, gradients, blending, scanlines, pixel-format processors — 134 units).
- **Rendering engine**: `ZR.DrawEngine` and its extensions cover 2D rendering, data-visualization charts (`ZR.DrawEngine.Chart.*` / `ZR.DrawEngine.ScriptChart.*`), 3D coordinates (`ZR.DrawEngine.Coord3D`), UI widgets and windows (`ZR.DrawEngine.UI.*`), video-frame rendering (`ZR.DrawEngine.H264` / `ZR.DrawEngine.H265` / `ZR.DrawEngine.Y4M`), plus FMX / VCL / LCL UI backends.
- **Video codecs**: pure-Pascal `ZR.h264.*` (decoder and encoder, Reader/Writer, frames and parameter sets) and `ZR.h265.*` (HEVC decoder and encoder, Reader/Writer); `ZR.FFMPEG.*` provides dynamic FFmpeg bindings (Reader / Writer / Player1–3 / Pusher / GPU / ExtractTool / DataMarshal) for container I/O, hardware acceleration and live streaming.
- **Cross-compiler and trimmable**: every unit under `source` is written to be cross-platform; platform-specific backends are marked `FMX`, `VCL` or `LCL` in the unit name. Use the whole library or trim it by unit dependency.

### Typical use cases

- Pure-Pascal in-memory image processing, rasterization and 2D/3D vector rendering without external runtimes.
- Embedding custom-drawn controls and charts in Delphi (FMX / VCL) or Lazarus/FPC (LCL) desktop applications.
- Decoding video frames straight into the raster/render pipeline, or handling containers, playback and streaming through FFmpeg.
- Acting as the graphics foundation of the Z audio/video family for Z-MediaKit, Z-H264, Z-H265 and related repositories.
- What this repository is not: an application framework or a streaming product. Build your own UI on `ZR.DrawEngine`, or use Z-MediaKit for a full media application.

## Architecture

| Layer | Unit groups | Role |
|---|---|---|
| Base closure | `ZR.Core`, `ZR.PascalStrings`, `ZR.MemoryStream`, `ZR.Geometry2D/3D`, `ZR.ListEngine`, `ZR.ZDB*`, `ZR.Learn.*`, etc. | Minimal dependency closure: memory, strings, containers, geometry, linear algebra, statistics |
| Raster container and image codecs | `ZR.MemoryRaster`, `ZR.MemoryRaster.PNG/WEBP/JPEG.*`, `ZR.MemoryRaster.CVTOOL.*` | `TMRaster`, pixel formats, PNG/WEBP/JPEG codecs, image operators |
| Vector rasterization | `ZR.Agg.*` | Paths, clipping, scanlines, blending, gradients, pixel-format processors |
| Rendering engine | `ZR.DrawEngine*`, `ZR.DrawEngine.Chart.*`, `ZR.DrawEngine.UI.*`, `ZR.DrawEngine.Coord3D*`, `ZR.DrawEngine.FMX/VCL/LCL.*` | 2D/3D drawing, charts, UI widgets, platform backends |
| Video codecs | `ZR.h264.*`, `ZR.h265.*`, `ZR.DrawEngine.H264/H265/Y4M` | H.264 / H.265 codecs and frame-rendering bridge |
| Containers and playback | `ZR.FFMPEG.*`, `ZR.MiniAudio.*`, `ZR.Sound.Bass.API` | FFmpeg bindings (read/write/play/push/GPU) and the minimal MiniAudio/Bass dependency for the FFmpeg players |
| Legacy demo compatibility units | `ZR.GBK*`, `ZR.NLP.Tables`, `ZR.MH*`, `ZR.TextTable`, `ZR.ZDB.FileIndexPackage_LIB`, `ZR.ZDB2.Json` | Kept only so old `Samples/` and `tools/` still resolve their unit names; the raster/render core does not depend on them |

## Repository layout and usage

```text
Z-Raster/
├── source/                  # all ZR.* units, .inc, .asm/.s/.obj, resources and fonts (658 files)
├── Samples/                 # legacy sample projects (kept as-is, not rebuilt in this pass)
├── tools/                   # legacy helper tools (kept as-is)
├── FFMPEGBuildeDone/        # prebuilt FFmpeg artifacts (multi-platform)
├── source-data/             # reproducible inputs: CodeBuilder config, PRP job and OX2 models, notes
├── LICENSE                  # GPL-3.0
├── THIRD_PARTY_NOTICES.md   # third-party notices and risk notes
├── llms.txt                 # repository index for large language models
├── README.md / README_en.md
└── clear_with_dcu.bat
```

### Minimal integration

Add `source` to the compiler unit search path (Delphi Library Path or FPC `-Fu`) and reference the `ZR.*` units you need:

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

- Units pull in compiler switches through `{$I ZR.Define.inc}`; `ZR.Define.inc` supports both FPC (objfpc by default, Delphi mode optional) and Delphi.
- Delphi command-line example (x64): `dcc64 -NS"<Delphi win64\release library directory>" -NSSystem;Xml;Data;Winapi;System.Win;Vcl;FMX -U source -NU <dcu output dir> YourProject.dpr`.
- FPC command-line example: `fpc -Mdelphi -Fu source -Fi source -FU <unit output dir> -FE <exe output dir> YourProject.lpr`.
- UI backends: VCL in `ZR.DrawEngine.VCL`; FMX in `ZR.DrawEngine.FMX`, `ZR.DrawEngine.SlowFMX`, `ZR.DrawEngine.ControlBoxForFMX`; LCL in `ZR.DrawEngine.LCL.Control`, `ZR.DrawEngine.LCL.Image`.

## Build and verification

The source tree is produced by two reproducible pipelines whose raw inputs are published in [`source-data/`](source-data/README_en.md):

1. **CodeBuilder**: 16 rules in `source-data/codebuilder/Z-Raster.code_cfg` export 658 files from the current Z mother code base (render, raster, H.264, H.265, FFmpeg and their minimal dependency closure, plus legacy demo-compatibility units).
2. **PascalUnitRewriteTool (PRP)**: `source-data/pascal-unit-rewriter/job.json` and `Z-Raster_Model.OX2` rename every exported `Z.*` unit to `ZR.*` (625 files renamed, covering `.pas` / `.inc` / `.asm` / `.obj` / `.s`, etc.).
3. **Compilation checks (measured on this revision)**:
   - Delphi 37.0 Win64 `dcc64`: 432 non-GUI core units + 5 VCL/FMX backend units compiled in smoke projects (core: 763,385 lines / 25.3 s; GUI: 395,312 lines / 15.4 s).
   - FPC 3.2.2 Win64 (Delphi mode): 432 non-GUI core units compiled (768,691 lines / 43.8 s); the 2 LCL backend units compiled with the Lazarus LCL (367,577 lines / 21.9 s).
   - These are **compile-only** checks: no GUI was launched and no demo or self-test was run.

## Project status and boundaries

- `source/` currently holds 658 files: 441 `.pas` units, about 356k lines of Pascal; 625 files carry the `ZR.*` namespace with no leftover `Z.*` unit names.
- Verified: compilation on Windows x64 with Delphi 37.0 and FPC 3.2.2 (scope above).
- Not verified: Linux / macOS / mobile targets, older Delphi versions (XE series, etc.), FMX/VCL under FPC or LCL under Delphi, and any run-time behaviour (drawing, decoding, playback, FFmpeg dynamic loading).
- The legacy `Samples/`, `tools/` and `FFMPEGBuildeDone/` trees are historical and kept as-is; they were **not rebuilt in this pass**. Compatibility units preserve most legacy `ZR.*` unit names, but no guarantee is made that every old sample builds unmodified.
- The FFmpeg bindings require matching FFmpeg shared libraries on the target system; H.264 / H.265 codecs are pure Pascal, with some SIMD paths supplied as in-repo `.asm` / `.s` / `.obj`.

## Related projects: the Z audio/video technology family

Z-Raster is the raster and rendering foundation of the Z audio/video family. Each repository can be used on its own; this repository does not force a dependency on the others:

- Application framework: [Z-MediaKit](https://github.com/PassByYou888/Z-MediaKit)
- Base video support libraries: [Z-H264](https://github.com/PassByYou888/Z-H264), [Z-H265](https://github.com/PassByYou888/Z-H265)
- Base audio support libraries: [MiniAudioPortPascal](https://github.com/PassByYou888/MiniAudioPortPascal), [Z-MP3](https://github.com/PassByYou888/Z-MP3), [Z-AAC](https://github.com/PassByYou888/Z-AAC), [Z-Flac](https://github.com/PassByYou888/Z-Flac), [Z-Opus](https://github.com/PassByYou888/Z-Opus)
- Build tool: [Z-PasMake](https://github.com/PassByYou888/Z-PasMake)

**Where this repository fits**: it supplies the raster container, vector rasterizer, rendering engine, built-in H.264/H.265 codecs and FFmpeg bindings that higher-level media frameworks and video libraries build on.

## Third-party components, license and risk notes

- The root `LICENSE` is the **GNU General Public License v3.0 (GPL-3.0)**; redistribution or modification must comply with its terms.
- `ZR.h264.*` and `ZR.h265.*` contain x64 assembly/SIMD implementations and lookup tables, and `ZR.FFMPEG.*` binds FFmpeg dynamically; see [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) for provenance, licensing and compliance notes.
- **H.264 (AVC) and H.265 (HEVC) are patent-encumbered video coding standards**: commercial distribution of encoders/decoders may require patent-pool licenses in some jurisdictions, and HEVC licensing is particularly complex. GPL-3.0 covers copyright only and grants no patent license; evaluate before commercial use.
- **FFmpeg** is distributed under LGPL/GPL depending on its build configuration; keep its notices when using or distributing FFmpeg shared libraries.
- This repository is provided "as is", without warranties of any kind.
- This section is not legal advice.

## License

GNU General Public License v3.0 — see [LICENSE](LICENSE).

## About the author

Author: qq600585 (Lao Zhang) · Since 2024 · Maintained. Issues and PRs are welcome; please compile and verify before adopting.

---

### History

This repository was formerly named `zRasterization2`. In December 2026 it was renamed to `Z-Raster` and re-exported from the current mother code with the unified `ZR.*` rename. The 2024-07-08 release notes from the old README are kept here as history.