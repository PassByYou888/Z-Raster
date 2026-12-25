# Z-Raster

> **Z-series open-source navigation**: this project is part of the Z-series open-source ecosystem. Project entry [zpascal.net/](https://zpascal.net/) · Capability and download overview [zpascal.net](https://zpascal.net/) · Desktop workbench [Z-Studio](https://zpascal.net/zstudio.html) · GitHub [@PassByYou888](https://github.com/PassByYou888) · Feedback [Issues](https://github.com/PassByYou888/Z-Raster/issues)

> Chinese version: [README.md](README.md) | English version: [README_en.md](README_en.md)

> **Development philosophy: human-centered, AI-assisted.** All of Lao Zhang's projects follow this principle: without AI, people can still competently take over and continue the existing development. For example, you can take a repository's code and carry on development completely independently of AI, relying on the source code, documentation and standard engineering workflows; AI is a force that accelerates development, not a barrier to taking over a project.

**The standalone raster and rendering-engine library of the Z family: a pure Pascal (Object Pascal) stack built around the `TMRaster` raster container, an Agg-style anti-aliased rasterizer, in-memory image codecs, 2D/3D/chart/UI rendering engines, built-in H.264 / H.265 codecs and FFmpeg bindings — unified under the `ZR.*` namespace, compatible with Delphi and FPC, GPL-3.0 licensed.**

> **To download the FFmpeg 9.0.2 prebuilt package, go directly to GitHub Releases: <https://github.com/PassByYou888/Z-Raster/releases/tag/v1.0.0>.** The prebuilt shared libraries are not stored in the source tree.

---

## What this repository is for

- **Raster foundation**: `ZR.MemoryRaster` provides the unified `TMRaster` in-memory raster, pixel-format conversion, font and text rasterization, and geometry drawing; `ZR.MemoryRaster.PNG` / `ZR.MemoryRaster.WEBP` / `ZR.MemoryRaster.JPEG.*` provide built-in codecs; `ZR.MemoryRaster.CVTOOL.*` provides 60+ image-processing and vision operators (filters, morphology, edges, corners, feature matching, optical flow, segmentation, and more).
- **Anti-aliased rasterizer**: `ZR.Agg.*` is a standalone Agg-style 2D vector rasterizer (paths, clipping, gradients, blending, scanlines, pixel-format processors — 134 units).
- **Rendering engine**: `ZR.DrawEngine` and its extensions cover 2D rendering, data-visualization charts (`ZR.DrawEngine.Chart.*` / `ZR.DrawEngine.ScriptChart.*`), 3D coordinates (`ZR.DrawEngine.Coord3D`), UI widgets and windows (`ZR.DrawEngine.UI.*`), video-frame rendering (`ZR.DrawEngine.H264` / `ZR.DrawEngine.H265` / `ZR.DrawEngine.Y4M`), plus FMX / VCL / LCL UI backends (the LCL side includes the OpenGL canvas backend `ZR.DrawEngine.LCL.OpenGL`).
- **Video codecs**: pure-Pascal `ZR.h264.*` (decoder and encoder, Reader/Writer, frames and parameter sets) and `ZR.h265.*` (HEVC decoder and encoder, Reader/Writer); `ZR.FFMPEG.*` provides dynamic FFmpeg bindings (Reader / Writer / Player1–3 / Pusher / GPU / ExtractTool / DataMarshal) for container I/O, hardware acceleration and live streaming.
- **Cross-compiler and trimmable**: every unit under `source` is written to be cross-platform; platform-specific backends are marked `FMX`, `VCL` or `LCL` in the unit name. Use the whole library or trim it by unit dependency.

### Typical use cases

- Pure-Pascal in-memory image processing, rasterization and 2D/3D vector rendering without external runtimes.
- Embedding custom-drawn controls and charts in Delphi (FMX / VCL) or Lazarus/FPC (LCL) desktop applications.
- Decoding video frames straight into the raster/render pipeline, or handling containers, playback and streaming through FFmpeg.
- Acting as the graphics foundation of the Z audio/video family for Z-MediaKit, Z-H264, Z-H265 and related repositories.
- What this repository is not: an application framework or a streaming product. Build your own UI on `ZR.DrawEngine`, or use Z-MediaKit for a full media application.

---

## Demos: nineteen runnable LCL labs

`demo/` ships 19 Lazarus / Free Pascal (LCL) demos. All of them have been actually built and run to completion on this machine (Windows x64, Lazarus + FPC 3.2.2), and their UI screenshots are laid out inline at the end of this file, each with a one-line caption above it.

- **Rendering (8)**: `_217_PrimitiveLanguage` drawing primitives; `_219_VectorPaths` path strokes and fills; `_225_UIPoster` typography and gradients; `_226_PlasmaField` per-pixel plasma field; `_234_WireframeTorus` 3D wireframe torus; `_267_ImageCodecQualityLab` image-codec quality comparison; `_322_Coord3DLab` 3D coordinate scene; `_333_Gallery` image widget fit modes and thumbnail browsing.
- **Charts (3)**: `_280_Chart_Overview` line / area / bar / pie; `_281_Chart_Trends` trends, gaps and stacking; `_285_Chart_Dashboard` an eleven-panel dashboard.
- **Image processing (1)**: `_601_CvTool_Overview` a capability board over real photos covering grayscale, threshold, blur, edges, Hough transform, contours and connected components.
- **Pure-Pascal H.264 (3)**: `_001_H264_ReaderWriterLab` reader/writer and playback; `_002_H264_EncoderLab` encoder parameter lab; `_003_H264_DecoderLab` decoder option lab.
- **Pure-Pascal H.265 (3)**: `_001_H265_ReaderWriterLab` reader/writer and playback; `_002_H265_EncoderLab` encoder parameter lab; `_003_H265_DecoderLab` decoder options and parameter-set inspection.
- **FFmpeg 9.0.2 comparison (1)**: `_900_FFmpegVsPascalCodec` compares libx264 / libx265 against the built-in pure-Pascal encoders (bitrate, timing, frame previews); put the seven FFmpeg 9.0.2 DLLs next to the exe or on `PATH` before running (prebuilt package in Releases, see above).

Build: run `powershell -ExecutionPolicy Bypass -File demo\Build_Demos.ps1` from the repository root; add `-Run` to build and auto-run every demo. Purpose, click path, automation command and measured results for each demo are in [`demo/README.md`](demo/README.md). Build outputs go to `demo/Binary` and `demo/Temp` (ignored by `.gitignore`); `demo/screenshots` holds the committed JPEG screenshots.

---

## Download the FFmpeg 9.0.2 prebuilt package

`ZR.FFMPEG.*` binds **FFmpeg 9.0.2** (ABI majors: avutil 61 / avcodec 63 / avformat 63 / avfilter 12 / avdevice 63 / swscale 10 / swresample 7). The matching prebuilt shared libraries are not stored in the source tree. **To download the FFmpeg 9.0.2 prebuilt package, go directly to GitHub Releases: <https://github.com/PassByYou888/Z-Raster/releases/tag/v1.0.0>.**

- `Z-Raster-FFmpeg-9.0.2-prebuilt.zip`: combined package for all 10 targets; after extraction it contains `FFmpeg-9.0.2-prebuilt/<platform>/`, `README.md`, `LICENSE.txt` and `SHA256SUMS.txt`;
- `ffmpeg-9.0.2-prebuilt-<platform>.7z`: per-platform archives (`win64`, `win32`, `winarm64`, `linux64`, `linux-arm64`, `linux-loongarch64`, `freebsd-x64`, `macos-x64`, `macos-arm64`, `android-arm64`).

Usage: extract and call `Load_ffmpeg('<extracted>/<platform>')`, or copy the seven shared libraries of that platform next to your executable. `win64` is the official gyan.dev full build (with libx264 / libx265); the other nine targets are self-built with `--enable-gpl --enable-libx264` (libx264 linked statically, no libx265). These binaries are distributed under GPL v3; see `README.md` and `SHA256SUMS.txt` inside the package for details and checksums. The in-repo `_900_FFmpegVsPascalCodec` demo has been run against this `win64` set.

---

## Architecture

- **Base closure**: `ZR.Core`, `ZR.PascalStrings`, `ZR.MemoryStream`, `ZR.Geometry2D/3D`, `ZR.ListEngine`, `ZR.ZDB*`, `ZR.Learn.*`, etc. — the minimal dependency closure for memory, strings, containers, geometry, linear algebra and statistics.
- **Raster container and image codecs**: `ZR.MemoryRaster`, `ZR.MemoryRaster.PNG/WEBP/JPEG.*`, `ZR.MemoryRaster.CVTOOL.*` — `TMRaster`, pixel formats, PNG/WEBP/JPEG codecs and image operators.
- **Vector rasterization**: `ZR.Agg.*` — paths, clipping, scanlines, blending, gradients and pixel-format processors.
- **Rendering engine**: `ZR.DrawEngine*`, `ZR.DrawEngine.Chart.*`, `ZR.DrawEngine.UI.*`, `ZR.DrawEngine.Coord3D*`, `ZR.DrawEngine.FMX/VCL/LCL.*` (including `ZR.DrawEngine.LCL.OpenGL`) — 2D/3D drawing, charts, UI widgets and platform backends.
- **Video codecs**: `ZR.h264.*`, `ZR.h265.*`, `ZR.DrawEngine.H264/H265/Y4M` — H.264 / H.265 codecs and the frame-rendering bridge.
- **Containers and playback**: `ZR.FFMPEG.*`, `ZR.MiniAudio.*`, `ZR.Sound.Bass.API` — FFmpeg bindings (read/write/play/push/GPU) and the minimal MiniAudio/Bass dependency for the FFmpeg players.
- **Legacy demo compatibility units**: `ZR.GBK*`, `ZR.NLP.Tables`, `ZR.MH*`, `ZR.TextTable`, `ZR.ZDB.FileIndexPackage_LIB`, `ZR.ZDB2.Json` — kept only so the old `tools/` and historical sample projects still resolve their unit names; the raster/render core does not depend on them.

---

## Repository layout and usage

- `source/` — all `ZR.*` units, `.inc`, `.asm/.s/.obj`, resources and fonts (659 files).
- `demo/` — 19 runnable LCL demos (sources, shared `Common/` shell, build scripts, `README.md`, and `screenshots/`).
- `tools/` — legacy helper tools (kept as-is).
- `source-data/` — reproducible inputs: CodeBuilder config, PRP job and OX2 models, notes.
- `LICENSE` — GPL-3.0; `THIRD_PARTY_NOTICES.md` — third-party notices and risk notes; `llms.txt` — repository index for large language models; `README.md` / `README_en.md` — Chinese and English documentation; `clear_with_dcu.bat` — cleanup script.

> The legacy `Samples/` and `FFMPEGBuildeDone/` directories have been removed from the repository; prebuilt FFmpeg libraries are now distributed as GitHub Release assets (see "Download the FFmpeg 9.0.2 prebuilt package" above).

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
- UI backends: VCL in `ZR.DrawEngine.VCL`; FMX in `ZR.DrawEngine.FMX`, `ZR.DrawEngine.SlowFMX`, `ZR.DrawEngine.ControlBoxForFMX`; LCL in `ZR.DrawEngine.LCL.Control`, `ZR.DrawEngine.LCL.Image`, `ZR.DrawEngine.LCL.OpenGL`.

---

## Build and verification

The source tree is produced by two reproducible pipelines whose raw inputs are published in [`source-data/`](source-data/README_en.md):

1. **CodeBuilder**: the 16 export rules in `source-data/codebuilder/Z-Raster.code_cfg` export 659 files from the current Z mother code base (render, raster, H.264, H.265, FFmpeg and their minimal dependency closure, plus legacy demo-compatibility units; the final entry `Rule_17` exports `<core-lib>\Render\LCL_Opengl\Z.DrawEngine.LCL.OpenGL.pas`).
2. **PascalUnitRewriteTool (PRP)**: `source-data/pascal-unit-rewriter/job.json` and `Z-Raster_Model.OX2` rename exported `Z.*` units to `ZR.*` (`.pas` / `.inc` / `.asm` / `.obj` / `.s`, etc.); the `Z.DrawEngine.LCL.OpenGL.pas` entry in the job brings the new LCL OpenGL backend into the rewrite. After rewriting, `ZR.MemoryRaster.pas` adds two manual compatibility aliases, `TMRaster = TMZR` and `TFontRaster = TFontZR`, for demos and callers that still use the mother-code type names.
3. **Compilation and run-time checks (measured on this revision, Windows x64)**:
   - Delphi 37.0 Win64 `dcc64`: 432 non-GUI core units + 5 VCL/FMX backend units compiled in smoke projects (core: 763,385 lines / 25.3 s; GUI: 395,312 lines / 15.4 s).
   - FPC 3.2.2 Win64 (Delphi mode): 432 non-GUI core units compiled (768,691 lines / 43.8 s); the 3 LCL backend units (`Control`, `Image`, `OpenGL`) compiled under Lazarus LCL together with all 19 demos.
   - **All 19 LCL demos were built and ran their automation to completion**: the 8 rendering demos produced UI screenshots via `--ui-shot` (Gallery via `--shot`); the 3 chart demos passed with `--auto=30`; `_601_CvTool_Overview --selftest` passed; the three H.264 self-tests passed 51, 91 and 48 checks; the three H.265 self-tests passed 55, 153 and 25 checks; `_900_FFmpegVsPascalCodec --auto` loaded the FFmpeg 9.0.2 win64 DLLs and completed libx264 / libx265 versus pure-Pascal comparisons. Screenshots are at the end of this file and in [`demo/screenshots/`](demo/screenshots); measured logs are summarized in [`demo/README.md`](demo/README.md).
   - Delphi remains **compile-only, no GUI was launched**; run-time verification was done under Lazarus / FPC 3.2.2 LCL.

---

## Project status and boundaries

- `source/` currently holds 659 files: 442 `.pas` units, about 405k lines of Pascal; 626 files carry the `ZR.*` namespace with no leftover `Z.*` unit names.
- Verified: compilation on Windows x64 with Delphi 37.0 and FPC 3.2.2; actual runs and self-tests of the 19 LCL demos (render, chart, CVTOOL, H.264, H.265, FFmpeg comparison) under FPC 3.2.2 (scope above).
- Not verified: Linux / macOS / mobile targets, older Delphi versions (XE series, etc.), FMX/VCL under FPC or LCL under Delphi, and run-time behaviour of Delphi-built binaries.
- The legacy `Samples/` and `FFMPEGBuildeDone/` trees were removed from the repository in this revision, and the FFmpeg 9.0.2 prebuilt shared libraries now live in GitHub Release assets (see above). The legacy `tools/` tree is kept as-is and was **not rebuilt in this pass**.
- The FFmpeg bindings require matching FFmpeg 9.0.2 shared libraries on the target system (download the prebuilt libraries from the Release assets); H.264 / H.265 codecs are pure Pascal, with some SIMD paths supplied as in-repo `.asm` / `.s` / `.obj`.

---

## Third-party components, license and risk notes

- The root `LICENSE` is the **GNU General Public License v3.0 or later (GPL-3.0-or-later)**; redistribution or modification must comply with its terms.
- `ZR.h264.*` and `ZR.h265.*` contain x64 assembly/SIMD implementations and lookup tables, and `ZR.FFMPEG.*` binds FFmpeg dynamically; see [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) for provenance, licensing and compliance notes.
- **OpenCV provenance (60 CVTool units)**: 57 of the 60 `ZR.MemoryRaster.CVTOOL.*` units cite OpenCV `modules/...` paths or say `Ported from` in their headers; OpenCV 4.x **Apache-2.0** (earlier 3.x: BSD-3-Clause) applies, so retain OpenCV copyright, NOTICE, modification statements and the license text (`LICENSES/Apache-2.0.txt`).
- **Other third-party components in the bundled closure**: AGG 2.4 / AggPasMod (AGG 2.4 Public License), IJG JPEG (IJG License, Thomas G. Lane), pascal_jls (MIT), CharLS (BSD-3-Clause), libwebp-derived code (BSD-3-Clause, Google), JsonDataObjects (MIT, Andreas Hausladen), mbed TLS Blowfish (Apache-2.0, ARM Limited), MD5 assembly (Peter Sawatzki / Maxim Masiutin, MPL-2.0 or LGPL-3.0-or-later), the Serpent reference implementation (no explicit upstream license text attached; residual risk), the libopus 1.5.2 port (BSD-3-Clause) and upstream miniaudio (Unlicense/MIT-0).
- **Historical AES / Int128**: `source/ZR.AES.pas` and `source/ZR.Int128.pas` still carry historical attribution notes to EldoS / Alexander Ionov and eStreamSoftware/delphi-int128 respectively and have not been replaced with clean-room rewrites; treat their license status as a residual risk.
- **H.264 (AVC) and H.265 (HEVC) are patent-encumbered video coding standards**: commercial distribution of encoders/decoders may require patent-pool licenses in some jurisdictions, and HEVC licensing is particularly complex. GPL-3.0 covers copyright only and grants no patent license; evaluate before commercial use.
- **FFmpeg** is distributed under LGPL/GPL depending on its build configuration; keep its notices when using or distributing FFmpeg shared libraries. The FFmpeg 9.0.2 prebuilt libraries attached to this repository's Release are distributed under GPL v3 and include `LICENSE.txt`.
- This repository is provided "as is", without warranties of any kind.
- This section is not legal advice.

---

## License

GNU General Public License v3.0 — see [LICENSE](LICENSE).

---

## Related projects: the Z audio/video technology family

Z-Raster is the raster and rendering foundation of the Z audio/video family. Each repository can be used on its own; this repository does not force a dependency on the others:

- Application framework: [Z-MediaKit](https://github.com/PassByYou888/Z-MediaKit)
- Base video support libraries: [Z-H264](https://github.com/PassByYou888/Z-H264), [Z-H265](https://github.com/PassByYou888/Z-H265)
- Base audio support libraries: [MiniAudioPortPascal](https://github.com/PassByYou888/MiniAudioPortPascal), [Z-MP3](https://github.com/PassByYou888/Z-MP3), [Z-AAC](https://github.com/PassByYou888/Z-AAC), [Z-Flac](https://github.com/PassByYou888/Z-Flac), [Z-Opus](https://github.com/PassByYou888/Z-Opus)
- Build tool: [Z-PasMake](https://github.com/PassByYou888/Z-PasMake)

**Where this repository fits**: it supplies the raster container, vector rasterizer, rendering engine, built-in H.264/H.265 codecs and FFmpeg bindings that higher-level media frameworks and video libraries build on.

---

## Technology Systems

Classified by source files:

- Rendering & Graphics (S09)
- Algorithms (S10)
- H.264 Video Codec (S13)
- H.265 / HEVC Video Codec (S14)
- FFmpeg & Media Playback (S15)
- Audio Codec & Speech (S16)
- Object Data & Storage (S02)
- Core Library (S01)

---

## Code Statistics

- Code lines (non-empty, non-comment): 550,368
- Physical lines: 700,144
- Code files: 825
- Language breakdown: Pascal 546,607 (99.3%); ASM 3,592 (0.7%); Shell/Bat/PS 169 (0.0%)
- Counting rules: code lines are non-empty, non-comment lines; binaries and form/project descriptor files are excluded.

---

## Hypothetical AI Regeneration Cost Estimate

> Note: This repository was not necessarily written entirely by AI; much of the code may be human-written. The figures below are only a hypothetical budget for regenerating the entire codebase with AI from scratch, not actual expenses. Based on December 2026 API list prices (1 USD ≈ 7.1 CNY), assuming daytime work (no DeepSeek off-peak discount) and, based on statistical estimates, an average of 3 or more failed attempts per project; here we conservatively assume 3 failures (1 success + 3 failed retries = 4 attempts in total), with 5x source tokens for input and 2x for output per attempt, excluding caching and Batch discounts.
>
> No project is conjured out of thin air: every project is built through repeated failures, setbacks, and retries, which is the normal way an AI agent develops software. Before agents and the AI era became mainstream, the author also frequently overturned his own designs and architectures; each overturn was a step forward, and each overturn meant starting over from scratch. Traces of this evolution can be seen in projects such as ZServer4D and in the path from ZNet to ZNetV2.

- Source size: about 6,618,229 tokens (estimated at 3.34 characters/token)
- Estimated token consumption: about 132,364,580 input tokens, about 52,945,832 output tokens
- DeepSeek (deepseek-v4-pro daytime): about ¥2,621 ($369)
- Claude (Claude Sonnet 5.5/5.6): about ¥5,639 ($794)
- GPT (GPT-6.2 Sol): about ¥5,639 ($794)

---

## Demo screenshots

All 19 screenshots below were generated by actually running the labs under `demo/` on Windows x64 with Lazarus + FPC 3.2.2 on 2026-12-21, then saved as JPEG quality 50 at `demo/screenshots/<project>.jpg`. The line above each image names the demo and what it highlights.

**`_217_PrimitiveLanguage` — drawing primitives: stroke weights, rotated rectangles, polygons, circles and alpha compositing**

![_217_PrimitiveLanguage drawing primitives](demo/screenshots/_217_PrimitiveLanguage.jpg)

**`_219_VectorPaths` — vector paths: strokes and fills for spirals, stars and wave paths**

![_219_VectorPaths vector paths](demo/screenshots/_219_VectorPaths.jpg)

**`_225_UIPoster` — typography and gradients: a poster page with text hierarchy, status bars and decorative geometry**

![_225_UIPoster UI poster](demo/screenshots/_225_UIPoster.jpg)

**`_226_PlasmaField` — per-pixel procedural rendering: a plasma texture from four sine layers**

![_226_PlasmaField plasma field](demo/screenshots/_226_PlasmaField.jpg)

**`_234_WireframeTorus` — projection, rotation and zoom of a 3D wireframe torus**

![_234_WireframeTorus wireframe torus](demo/screenshots/_234_WireframeTorus.jpg)

**`_267_ImageCodecQualityLab` — PNG / JPEG / WEBP codec quality and block-error comparison**

![_267_ImageCodecQualityLab image codec quality lab](demo/screenshots/_267_ImageCodecQualityLab.jpg)

**`_322_Coord3DLab` — 3D coordinate system, grid plane, cubes and axis projection**

![_322_Coord3DLab 3D coordinate lab](demo/screenshots/_322_Coord3DLab.jpg)

**`_333_Gallery` — four image-widget fit modes, thumbnail browsing and alpha control**

![_333_Gallery image gallery](demo/screenshots/_333_Gallery.jpg)

**`_280_Chart_Overview` — line, area, bar and pie chart overview**

![_280_Chart_Overview chart overview](demo/screenshots/_280_Chart_Overview.jpg)

**`_281_Chart_Trends` — trend lines, gap handling, stacked areas and stacked bars**

![_281_Chart_Trends chart trends](demo/screenshots/_281_Chart_Trends.jpg)

**`_285_Chart_Dashboard` — eleven-panel chart dashboard**

![_285_Chart_Dashboard chart dashboard](demo/screenshots/_285_Chart_Dashboard.jpg)

**`_601_CvTool_Overview` — CVTOOL capability board: grayscale, threshold, blur, Canny edges, Hough transform, contours and connected components**

![_601_CvTool_Overview CVTOOL capability board](demo/screenshots/_601_CvTool_Overview.jpg)

**`_001_H264_ReaderWriterLab` — pure-Pascal H.264 reader/writer and playback (51 self-test checks passed)**

![_001_H264_ReaderWriterLab H.264 reader/writer lab](demo/screenshots/_001_H264_ReaderWriterLab.jpg)

**`_002_H264_EncoderLab` — pure-Pascal H.264 encoder parameter lab (91 self-test checks passed)**

![_002_H264_EncoderLab H.264 encoder lab](demo/screenshots/_002_H264_EncoderLab.jpg)

**`_003_H264_DecoderLab` — pure-Pascal H.264 decoder options lab (48 self-test checks passed)**

![_003_H264_DecoderLab H.264 decoder lab](demo/screenshots/_003_H264_DecoderLab.jpg)

**`_001_H265_ReaderWriterLab` — pure-Pascal H.265 reader/writer and playback (55 self-test checks passed)**

![_001_H265_ReaderWriterLab H.265 reader/writer lab](demo/screenshots/_001_H265_ReaderWriterLab.jpg)

**`_002_H265_EncoderLab` — pure-Pascal H.265 encoder parameter lab (153 self-test checks passed)**

![_002_H265_EncoderLab H.265 encoder lab](demo/screenshots/_002_H265_EncoderLab.jpg)

**`_003_H265_DecoderLab` — pure-Pascal H.265 decoder with SPS / VUI / PPS inspection (25 self-test checks passed)**

![_003_H265_DecoderLab H.265 decoder lab](demo/screenshots/_003_H265_DecoderLab.jpg)

**`_900_FFmpegVsPascalCodec` — FFmpeg 9.0.2 libx264 / libx265 versus built-in pure-Pascal encoders**

![_900_FFmpegVsPascalCodec FFmpeg versus pure-Pascal codecs](demo/screenshots/_900_FFmpegVsPascalCodec.jpg)

---

## About the author

Author: qq600585 (Lao Zhang) · Since 2024 · Maintained. Issues and PRs are welcome; please compile and verify before adopting.

---

### History

This repository was formerly named `zRasterization2`. In December 2026 it was renamed to `Z-Raster` and re-exported from the current mother code with the unified `ZR.*` rename. The 2024-07-08 release notes from the old README are kept here as history.
