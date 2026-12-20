{ ****************************************************************************** }
{ * Z.DrawEngine.Chart.All                                                   * }
{ * Convenience aggregator for the built-in chart types.                      * }
{ *                                                                           * }
{ * Series types register themselves in their unit initialisation sections.    * }
{ * A program that only lists Z.DrawEngine.Chart will get a registry without   * }
{ * any built-in type and AddSeries('bar', ...) will fail at run time. Adding  * }
{ * this unit to the uses clause pulls in every built-in type, so a small      * }
{ * program can simply write:                                                  * }
{ *                                                                           * }
{ *   uses Z.DrawEngine.Chart, Z.DrawEngine.Chart.All;                         * }
{ *                                                                           * }
{ * Lean builds may instead list only the type units they actually use, e.g.   * }
{ * Z.DrawEngine.Chart.Line and Z.DrawEngine.Chart.Bar; the linker then drops  * }
{ * the unused renderers.                                                      * }
{ ****************************************************************************** }
unit ZR.DrawEngine.Chart.All;

{$DEFINE FPC_DELPHI_MODE}
{$I ZR.Define.inc}

interface

{ No declarations: the value of this unit is its dependency list. The compiler
  emits the initialisation sections of all listed units because they are used
  here, and those sections call RegisterChartSeries. }
uses
  ZR.DrawEngine.Chart.Reference,
  ZR.DrawEngine.Chart.Line,
  ZR.DrawEngine.Chart.Area,
  ZR.DrawEngine.Chart.Bar,
  ZR.DrawEngine.Chart.Scatter,
  ZR.DrawEngine.Chart.Pie,
  ZR.DrawEngine.Chart.Histogram,
  ZR.DrawEngine.Chart.Candle,
  ZR.DrawEngine.Chart.ErrorBar,
  ZR.DrawEngine.Chart.Roc,
  ZR.DrawEngine.Chart.Box,
  ZR.DrawEngine.Chart.Heatmap,
  ZR.DrawEngine.Chart.Depth3D,
  ZR.DrawEngine.Chart.Solid3D,
  ZR.DrawEngine.Chart.Project3D,
  ZR.DrawEngine.Chart.Disc3D,
  ZR.DrawEngine.Chart.ProjectDisc,
  ZR.DrawEngine.Chart.Surface3D,
  ZR.DrawEngine.Chart.Composite,
  ZR.DrawEngine.Chart.Hierarchy;

implementation

end.
