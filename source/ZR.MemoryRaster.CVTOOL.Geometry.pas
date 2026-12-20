{ ******************************************************************************** }
{ * Z.MemoryRaster.CVTOOL : flip and transpose for 8-bit planes and rasters.     * }
{ *                                                                              * }
{ * Source of truth: modules/core/src/copy.cpp                                   * }
{ *   flip (line ~1200), transpose (line ~1350). OpenCV flip codes map to        * }
{ *   our enum as 0 -> tfmVertical, 1 -> tfmHorizontal, -1 -> tfmBoth.           * }
{ *                                                                              * }
{ * Semantics reproduced                                                         * }
{ * - FlipPlaneTo mirrors rows for tfmVertical, columns for tfmHorizontal and    * }
{ *   both axes for tfmBoth. The operation is exact byte copying; no             * }
{ *   interpolation and no border.                                               * }
{ * - TransposePlaneTo swaps rows and columns: Dst(x,y) = Src(y,x). Dst is       * }
{ *   resized to Height x Width.                                                 * }
{ * - Both plane entry points accept Src = Dst. An internal temporary plane is   * }
{ *   used for the aliased case so the source is never overwritten before it is  * }
{ *   read. Nil or empty Src collapses Dst to 0x0.                               * }
{ * - Raster wrappers copy all four channels, including alpha. They are exact    * }
{ *   colour copies, not grey conversions.                                       * }
{ ******************************************************************************** }

unit ZR.MemoryRaster.CVTOOL.Geometry;

{$DEFINE FPC_DELPHI_MODE}
{$I ZR.Define.inc}

interface

uses
  SysUtils, Types,
  ZR.Core, ZR.PascalStrings, ZR.MemoryRaster,
  ZR.MemoryRaster.CVTOOL.Base;

type
  TCVTOOLFlipMode = (tfmVertical, tfmHorizontal, tfmBoth);

procedure FlipPlaneTo(const Src, Dst: TRasterPlane8; const Mode: TCVTOOLFlipMode);
function FlipPlane(const Src: TRasterPlane8; const Mode: TCVTOOLFlipMode): TRasterPlane8;

procedure TransposePlaneTo(const Src, Dst: TRasterPlane8);
function TransposePlane(const Src: TRasterPlane8): TRasterPlane8;

procedure FlipRasterTo(const Src, Dst: TMZR; const Mode: TCVTOOLFlipMode);
function FlipRaster(const Src: TMZR; const Mode: TCVTOOLFlipMode): TMZR;

procedure TransposeRasterTo(const Src, Dst: TMZR);
function TransposeRaster(const Src: TMZR): TMZR;

implementation

procedure CopyPlane(const Src, Dst: TRasterPlane8);
var
  X, Y: Integer;
  SrcRow, DstRow: PByte;
begin
  Dst.SetSize(Src.Width, Src.Height, 0);
  for Y := 0 to Src.Height - 1 do
    begin
      SrcRow := Src.ScanLine[Y];
      DstRow := Dst.ScanLine[Y];
      for X := 0 to Src.Width - 1 do
          DstRow[X] := SrcRow[X];
    end;
end;

procedure FlipPlaneTo(const Src, Dst: TRasterPlane8; const Mode: TCVTOOLFlipMode);
var
  Tmp: TRasterPlane8;
  X, Y, SX, SY: Integer;
begin
  if Dst = nil then
      Exit;
  if (Src = nil) or Src.IsEmpty then
    begin
      Dst.SetSize(0, 0, 0);
      Exit;
    end;

  Tmp := TRasterPlane8.Create;
  try
    Tmp.SetSize(Src.Width, Src.Height, 0);
    for Y := 0 to Src.Height - 1 do
      for X := 0 to Src.Width - 1 do
        begin
          if Mode in [tfmHorizontal, tfmBoth] then
              SX := Src.Width - 1 - X
          else
              SX := X;
          if Mode in [tfmVertical, tfmBoth] then
              SY := Src.Height - 1 - Y
          else
              SY := Y;
          Tmp.Pixel[X, Y] := Src.Pixel[SX, SY];
        end;
    if Dst <> Src then
        Dst.SetSize(Src.Width, Src.Height, 0);
    for Y := 0 to Src.Height - 1 do
      for X := 0 to Src.Width - 1 do
          Dst.Pixel[X, Y] := Tmp.Pixel[X, Y];
  finally
    DisposeObject(Tmp);
  end;
end;

function FlipPlane(const Src: TRasterPlane8; const Mode: TCVTOOLFlipMode): TRasterPlane8;
begin
  Result := TRasterPlane8.Create;
  try
    FlipPlaneTo(Src, Result, Mode);
  except
    DisposeObject(Result);
    raise;
  end;
end;

procedure TransposePlaneTo(const Src, Dst: TRasterPlane8);
var
  Tmp: TRasterPlane8;
  X, Y: Integer;
begin
  if Dst = nil then
      Exit;
  if (Src = nil) or Src.IsEmpty then
    begin
      Dst.SetSize(0, 0, 0);
      Exit;
    end;

  Tmp := TRasterPlane8.Create;
  try
    Tmp.SetSize(Src.Height, Src.Width, 0);
    for Y := 0 to Src.Height - 1 do
      for X := 0 to Src.Width - 1 do
          Tmp.Pixel[Y, X] := Src.Pixel[X, Y];
    if Dst = Src then
        CopyPlane(Tmp, Src)
    else
      begin
        Dst.SetSize(Src.Height, Src.Width, 0);
        for Y := 0 to Tmp.Height - 1 do
          for X := 0 to Tmp.Width - 1 do
              Dst.Pixel[X, Y] := Tmp.Pixel[X, Y];
      end;
  finally
    DisposeObject(Tmp);
  end;
end;

function TransposePlane(const Src: TRasterPlane8): TRasterPlane8;
begin
  Result := TRasterPlane8.Create;
  try
    TransposePlaneTo(Src, Result);
  except
    DisposeObject(Result);
    raise;
  end;
end;

procedure FlipRasterTo(const Src, Dst: TMZR; const Mode: TCVTOOLFlipMode);
var
  Tmp: TMZR;
  X, Y, SX, SY: Integer;
  SrcRow, DstRow: PRColorArray;
begin
  if Dst = nil then
      Exit;
  if (Src = nil) or (Src.Width <= 0) or (Src.Height <= 0) then
    begin
      Dst.SetSize(0, 0, 0);
      Exit;
    end;

  Tmp := TMZR.Create;
  try
    Tmp.SetSize(Src.Width, Src.Height);
    for Y := 0 to Src.Height - 1 do
      begin
        SrcRow := Src.ScanLine[Y];
        DstRow := Tmp.ScanLine[Y];
        for X := 0 to Src.Width - 1 do
          begin
            if Mode in [tfmHorizontal, tfmBoth] then
                SX := Src.Width - 1 - X
            else
                SX := X;
            if Mode in [tfmVertical, tfmBoth] then
                SY := Src.Height - 1 - Y
            else
                SY := Y;
            DstRow^[X] := Src.ScanLine[SY]^[SX];
          end;
      end;
    if Dst <> Src then
        Dst.SetSize(Src.Width, Src.Height);
    for Y := 0 to Src.Height - 1 do
      begin
        SrcRow := Tmp.ScanLine[Y];
        DstRow := Dst.ScanLine[Y];
        for X := 0 to Src.Width - 1 do
            DstRow^[X] := SrcRow^[X];
      end;
  finally
    DisposeObject(Tmp);
  end;
end;

function FlipRaster(const Src: TMZR; const Mode: TCVTOOLFlipMode): TMZR;
begin
  Result := TMZR.Create;
  try
    FlipRasterTo(Src, Result, Mode);
  except
    DisposeObject(Result);
    raise;
  end;
end;

procedure TransposeRasterTo(const Src, Dst: TMZR);
var
  Tmp: TMZR;
  X, Y: Integer;
  SrcRow, DstRow: PRColorArray;
begin
  if Dst = nil then
      Exit;
  if (Src = nil) or (Src.Width <= 0) or (Src.Height <= 0) then
    begin
      Dst.SetSize(0, 0, 0);
      Exit;
    end;

  Tmp := TMZR.Create;
  try
    Tmp.SetSize(Src.Height, Src.Width);
    for Y := 0 to Src.Height - 1 do
      begin
        SrcRow := Src.ScanLine[Y];
        for X := 0 to Src.Width - 1 do
            Tmp.Pixel[Y, X] := SrcRow^[X];
      end;
    if Dst = Src then
      begin
        Src.SetSize(Tmp.Width, Tmp.Height);
        for Y := 0 to Tmp.Height - 1 do
          begin
            SrcRow := Tmp.ScanLine[Y];
            DstRow := Src.ScanLine[Y];
            for X := 0 to Tmp.Width - 1 do
                DstRow^[X] := SrcRow^[X];
          end;
      end
    else
      begin
        Dst.SetSize(Tmp.Width, Tmp.Height);
        for Y := 0 to Tmp.Height - 1 do
          begin
            SrcRow := Tmp.ScanLine[Y];
            DstRow := Dst.ScanLine[Y];
            for X := 0 to Tmp.Width - 1 do
                DstRow^[X] := SrcRow^[X];
          end;
      end;
  finally
    DisposeObject(Tmp);
  end;
end;

function TransposeRaster(const Src: TMZR): TMZR;
begin
  Result := TMZR.Create;
  try
    TransposeRasterTo(Src, Result);
  except
    DisposeObject(Result);
    raise;
  end;
end;

end.
