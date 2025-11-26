unit UOpenData;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, VCLTee.TeEngine,
  Vcl.ExtCtrls, VCLTee.TeeProcs, VCLTee.Chart, UTeeChartEx, VCLTee.Series,
  Vcl.StdCtrls, Vcl.Buttons, DateUtils, UFS;

type
  TFOpenData = class(TForm)
    od1: TOpenDialog;
    MainMenu1: TMainMenu;
    Open1: TMenuItem;
    Panel1: TPanel;
    GridPanel1: TGridPanel;
    ChartSchet: TChartEx;
    ChartTemp: TChartEx;
    ChartADC: TChartEx;
    Series1: TLineSeries;
    Series2: TLineSeries;
    Series3: TLineSeries;
    Panel2: TPanel;
    GroupBox4: TGroupBox;
    BitBtn4: TBitBtn;
    rgZoom: TRadioGroup;
    GroupBox5: TGroupBox;
    cbAutoScaleX: TCheckBox;
    cbAutoScaleY: TCheckBox;
    leYmin: TLabeledEdit;
    leYmax: TLabeledEdit;
    btnSetSchetMax: TBitBtn;
    btnSetSchetMin: TBitBtn;
    CbAutoTemp: TCheckBox;
    leTempMax: TLabeledEdit;
    btnSetTempMax: TBitBtn;
    btnSetTempMin: TBitBtn;
    leTempMin: TLabeledEdit;
    cbAutoADC: TCheckBox;
    leADCMax: TLabeledEdit;
    btnSetADCMax: TBitBtn;
    btnSetADCMin: TBitBtn;
    leADCMin: TLabeledEdit;
    Label1: TLabel;
    Label2: TLabel;
    btnPanVisible: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure Open1Click(Sender: TObject);
    procedure rgZoomClick(Sender: TObject);
    procedure cbAutoScaleXClick(Sender: TObject);
    procedure cbAutoScaleYClick(Sender: TObject);
    procedure CbAutoTempClick(Sender: TObject);
    procedure cbAutoADCClick(Sender: TObject);
    procedure btnSetSchetMaxClick(Sender: TObject);
    procedure btnSetSchetMinClick(Sender: TObject);
    procedure btnSetTempMaxClick(Sender: TObject);
    procedure btnSetTempMinClick(Sender: TObject);
    procedure btnSetADCMaxClick(Sender: TObject);
    procedure btnSetADCMinClick(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure leYmaxEnter(Sender: TObject);
    procedure leYmaxExit(Sender: TObject);
    procedure leYminEnter(Sender: TObject);
    procedure leYminExit(Sender: TObject);
    procedure leTempMaxEnter(Sender: TObject);
    procedure leTempMaxExit(Sender: TObject);
    procedure leTempMinEnter(Sender: TObject);
    procedure leTempMinExit(Sender: TObject);
    procedure leADCMaxEnter(Sender: TObject);
    procedure leADCMaxExit(Sender: TObject);
    procedure leADCMinEnter(Sender: TObject);
    procedure leADCMinExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPanVisibleClick(Sender: TObject);
  private
    fOnlyPlotn: boolean;
    XLast: TDateTime;
    procedure PlotDataFile(FN: string);
    procedure SetOnlyPlotn(const Value: boolean);
  public
    property OnlyPlotn: boolean read FOnlyPlotn write SetOnlyPlotn;
  end;

implementation

{$R *.dfm}

uses UPlotnomerFr;

procedure TFOpenData.BitBtn4Click(Sender: TObject);
begin
  ChartSChet.UndoZoom;
  if not fOnlyPlotn then
  begin
    ChartTemp.UndoZoom;
    ChartADC.UndoZoom;
  end;

end;

procedure TFOpenData.btnPanVisibleClick(Sender: TObject);
begin
  if btnPanVisible.Caption = '->' then
  begin
    btnPanVisible.Caption := '<-';
    Panel2.Visible := false;
  end
  else
  begin
    btnPanVisible.Caption := '->';
    Panel2.Visible := true;
  end;

end;

procedure TFOpenData.btnSetADCMaxClick(Sender: TObject);
var
  temp:double;
begin
  if TryStrToFloat(leADCMax.Text, temp, FS) then
  begin
    ChartADC.LeftAxis.Automatic := false;
    cbAutoADC.Checked := false;
    ChartADC.LeftAxis.Maximum := temp;
    leADCMax.Font.Color := clBlack;
  end
  else leADCMax.Font.Color := clRed;
end;

procedure TFOpenData.btnSetADCMinClick(Sender: TObject);
var
  temp:double;
begin
  if TryStrToFloat(leADCMin.Text, temp, FS) then
  begin
    ChartADC.LeftAxis.Automatic := false;
    cbAutoADC.Checked := false;
    ChartADC.LeftAxis.Minimum := temp;
    leADCMin.Font.Color := clBlack;
  end
  else leADCMin.Font.Color := clRed;
end;

procedure TFOpenData.btnSetSchetMaxClick(Sender: TObject);
var
  temp:double;
begin
  if TryStrToFloat(leYMax.Text, temp, FS) then
  begin
    ChartSchet.LeftAxis.Automatic := false;
    cbAutoScaleY.Checked := false;
    ChartSchet.LeftAxis.Maximum := temp;
    leYMax.Font.Color := clBlack;
  end
  else leYMax.Font.Color := clRed;
end;

procedure TFOpenData.btnSetSchetMinClick(Sender: TObject);
var
  temp:double;
begin
  if TryStrToFloat(leYMin.Text, temp, FS) then
  begin
    ChartSchet.LeftAxis.Automatic := false;
    cbAutoScaleY.Checked := false;
    ChartSchet.LeftAxis.Minimum := temp;
    leYMin.Font.Color := clBlack;
  end
  else leYMin.Font.Color := clRed;
end;

procedure TFOpenData.btnSetTempMaxClick(Sender: TObject);
var
  temp:double;
begin
  if TryStrToFloat(leTempMax.Text, temp, FS) then
  begin
    ChartTemp.LeftAxis.Automatic := false;
    cbAutoTemp.Checked := false;
    ChartTemp.LeftAxis.Maximum := temp;
    leTempMax.Font.Color := clBlack;
  end
  else leTempMax.Font.Color := clRed;
end;

procedure TFOpenData.btnSetTempMinClick(Sender: TObject);
var
  temp:double;
begin
  if TryStrToFloat(leTempMin.Text, temp, FS) then
  begin
    ChartTemp.LeftAxis.Automatic := false;
    cbAutoTemp.Checked := false;
    ChartTemp.LeftAxis.Minimum := temp;
    leTempMax.Font.Color := clBlack;
  end
  else leTempMax.Font.Color := clRed;
end;

procedure TFOpenData.cbAutoADCClick(Sender: TObject);
begin
  if cbAutoADC.Checked then
  begin
    ChartADC.LeftAxis.Automatic := true
  end
  else
  begin
    ChartADC.LeftAxis.Automatic := false;
  end;

end;

procedure TFOpenData.cbAutoScaleXClick(Sender: TObject);
begin
  if cbAutoScaleX.Checked then
  begin
    ChartSchet.BottomAxis.Automatic := true;
    if not fOnlyPlotn then
    begin
      ChartTemp.BottomAxis.Automatic := true;
      ChartADC.BottomAxis.Automatic := true;
    end;
    rgZoom.ItemIndex := -1;
  end
  else
  begin
    ChartSchet.BottomAxis.Automatic := false;
    if not fOnlyPlotn then
    begin
      ChartTemp.BottomAxis.Automatic := false;
      ChartADC.BottomAxis.Automatic := false;
    end;
  end;

end;

procedure TFOpenData.cbAutoScaleYClick(Sender: TObject);
begin
  if cbAutoScaleY.Checked then
  begin
    ChartSchet.LeftAxis.Automatic := true
  end
  else
  begin
    ChartSchet.LeftAxis.Automatic := false;
  end;
end;

procedure TFOpenData.CbAutoTempClick(Sender: TObject);
begin
  if cbAutoTemp.Checked then
  begin
    ChartTemp.LeftAxis.Automatic := true
  end
  else
  begin
    ChartTemp.LeftAxis.Automatic := false;
  end;

end;

procedure TFOpenData.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TFOpenData.FormShow(Sender: TObject);
var
  i: integer;
begin
  od1.InitialDir := ExtractFilePath(Application.ExeName) + 'data\';
  if od1.Execute then
  begin
    if fOnlyPlotn then
    begin
      ChartSchet.LeftAxis.Title.Caption := 'ѕлотность';
      cbAutoScaleY.Caption := 'јвто ѕлотность';
      leYMax.EditLabel.Caption := 'ѕлотность максимум';
      leYMin.EditLabel.Caption := 'ѕлотность минимум';
      // ”дал€ем все контролы из строки
      for I := GridPanel1.ControlCollection.Count - 1 downto 0 do
      begin
        if GridPanel1.ControlCollection[I].Row = 1 then
          GridPanel1.ControlCollection[I].Control.Free;
      end;

      GridPanel1.RowCollection.Delete(1);

      //лишние кнопки, если только плотность
      cbAutoTemp.Visible := false;
      cbAutoADC.Visible := false;
      leTempMax.Visible := false;
      leTempMin.Visible := false;
      leADCMax.Visible := false;
      leADCMin.Visible := false;

      btnSetTempMax.Visible := false;
      btnSetTempMin.Visible := false;
      btnSetADCMax.Visible := false;
      btnSetADCMin.Visible := false;
    end;

    PlotDataFile(od1.FileName);
  end;
end;

procedure TFOpenData.leADCMaxEnter(Sender: TObject);
begin
  btnSetADCMax.Default := true;
end;

procedure TFOpenData.leADCMaxExit(Sender: TObject);
begin
  btnSetADCMax.Default := false;
end;

procedure TFOpenData.leADCMinEnter(Sender: TObject);
begin
  btnSetADCMin.Default := true;
end;

procedure TFOpenData.leADCMinExit(Sender: TObject);
begin
  btnSetADCMin.Default := false;
end;

procedure TFOpenData.leTempMaxEnter(Sender: TObject);
begin
  btnSetTempMax.Default := true;
end;

procedure TFOpenData.leTempMaxExit(Sender: TObject);
begin
  btnSetTempMax.Default := false;
end;

procedure TFOpenData.leTempMinEnter(Sender: TObject);
begin
  btnSetTempMin.Default := true;
end;

procedure TFOpenData.leTempMinExit(Sender: TObject);
begin
  btnSetTempMin.Default := false;
end;

procedure TFOpenData.leYmaxEnter(Sender: TObject);
begin
  btnSetSchetMax.Default := true;
end;

procedure TFOpenData.leYmaxExit(Sender: TObject);
begin
  btnSetSchetMax.Default := false;
end;

procedure TFOpenData.leYminEnter(Sender: TObject);
begin
  btnSetSchetMin.Default := true;

end;

procedure TFOpenData.leYminExit(Sender: TObject);
begin
  btnSetSchetMin.Default := false;
end;

procedure TFOpenData.Open1Click(Sender: TObject);
begin
  od1.InitialDir := ExtractFilePath(Application.ExeName) + 'data\';
  if od1.Execute then
  begin
    PlotDataFile(od1.FileName);
  end;
end;

procedure TFOpenData.PlotDataFile(FN: string);
var
  sl, sl2: TStringList;
  i: integer;
begin
  ChartSchet.Series[0].Clear;
  if not fOnlyPlotn then
  begin
    ChartTemp.Series[0].Clear;
    ChartADC.Series[0].Clear;
  end;

  sl := TStringList.Create;
  sl2 := TStringList.Create;
  try
    sl.LoadFromFile(FN);
    sl2.Delimiter := #9;
    sl2.StrictDelimiter := true;
    for i := 1 to sl.Count-1 do
    begin
      sl2.DelimitedText := sl[i];
      if sl2.Count>=6 then
      begin
        XLast := StrToDateTime(sl2[0]);
//        ChartSchet.Series[0].AddXY(StrToDateTime(sl2[0]), StrToFloat(sl2[7])); //Density
        if fOnlyPlotn then
        begin
          ChartSchet.Series[0].AddXY(StrToDateTime(sl2[0]), StrToFloat(sl2[7])); //плотность
        end
        else
        begin
          ChartSchet.Series[0].AddXY(StrToDateTime(sl2[0]), StrToFloat(sl2[5])); //Schet
          ChartTemp.Series[0].AddXY(StrToDateTime(sl2[0]), StrToFloat(sl2[3]));
          ChartADC.Series[0].AddXY(StrToDateTime(sl2[0]), StrToFloat(sl2[4]));
        end;
      end;
    end;
  finally
    sl.Free;
    sl2.Free;
  end;
  Label2.Caption := FN;
end;

procedure TFOpenData.rgZoomClick(Sender: TObject);
begin
  if rgZoom.ItemIndex = 0 then
  begin
    cbAutoScaleX.Checked := false;
    ChartSchet.BottomAxis.Automatic := false;
    ChartSchet.BottomAxis.Maximum := XLast;
    ChartSchet.BottomAxis.Minimum := 0;
    if not fOnlyPlotn then
    begin
      ChartTemp.BottomAxis.Automatic := false;
      ChartTemp.BottomAxis.Maximum := XLast;
      ChartTemp.BottomAxis.Minimum := 0;
      ChartADC.BottomAxis.Automatic := false;
      ChartADC.BottomAxis.Maximum := XLast;
      ChartADC.BottomAxis.Minimum := 0;
    end;
  end;
  if rgZoom.ItemIndex = 1 then // последний час
  begin
    cbAutoScaleX.Checked := false;
    ChartSchet.BottomAxis.Automatic := false;
    ChartSchet.BottomAxis.Minimum := IncMinute(XLast, -60);
    ChartSchet.BottomAxis.Maximum := XLast;
    if not fOnlyPlotn then
    begin
      ChartTemp.BottomAxis.Automatic := false;
      ChartTemp.BottomAxis.Minimum := IncMinute(XLast, -60);
      ChartTemp.BottomAxis.Maximum := XLast;
      ChartADC.BottomAxis.Automatic := false;
      ChartADC.BottomAxis.Minimum := IncMinute(XLast, -60);
      ChartADC.BottomAxis.Maximum := XLast;
    end;
  end;
  if rgZoom.ItemIndex = 2 then //последние 10 мин
  begin
    cbAutoScaleX.Checked := false;
    ChartSchet.BottomAxis.Automatic := false;
    ChartSchet.BottomAxis.Minimum := IncMinute(XLast, -10);
    ChartSchet.BottomAxis.Maximum := XLast;
    if not fOnlyPlotn then
    begin
      ChartTemp.BottomAxis.Automatic := false;
      ChartTemp.BottomAxis.Minimum := IncMinute(XLast, -10);
      ChartTemp.BottomAxis.Maximum := XLast;
      ChartADC.BottomAxis.Automatic := false;
      ChartADC.BottomAxis.Minimum := IncMinute(XLast, -10);
      ChartADC.BottomAxis.Maximum := XLast;
    end;
  end;
  if rgZoom.ItemIndex = 3 then //последн€€ 1 мин
  begin
    cbAutoScaleX.Checked := false;
    ChartSchet.BottomAxis.Automatic := false;
    ChartSchet.BottomAxis.Minimum := IncMinute(XLast, -1);
    ChartSchet.BottomAxis.Maximum := XLast;
    if not fOnlyPlotn then
    begin
      ChartTemp.BottomAxis.Automatic := false;
      ChartTemp.BottomAxis.Minimum := IncMinute(XLast, -1);
      ChartTemp.BottomAxis.Maximum := XLast;
      ChartADC.BottomAxis.Automatic := false;
      ChartADC.BottomAxis.Minimum := IncMinute(XLast, -1);
      ChartADC.BottomAxis.Maximum := XLast;
    end;
  end;

end;

procedure TFOpenData.SetOnlyPlotn(const Value: boolean);
begin
  FOnlyPlotn := Value;
end;

end.
