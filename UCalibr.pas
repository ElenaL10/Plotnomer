unit UCalibr;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  VCLTee.TeEngine, VCLTee.Series, VCLTee.TeeProcs, VCLTee.Chart, UTeeChartEx, DateUtils, UThrData, UMustComPort, UFS,
  UCalibrPoint, System.Generics.Collections, System.Generics.Defaults, UMinimazedChildForms;

type
  TKoeff = record
    k: double;
    b: double;
  end;

  TFCalibr = class(TForm)
    GroupBox1: TGroupBox;
    leP1: TLabeledEdit;
    leP2: TLabeledEdit;
    leTimeRun1: TLabeledEdit;
    leTimeRun2: TLabeledEdit;
    bbStart1: TBitBtn;
    bbStop1: TBitBtn;
    bbStart2: TBitBtn;
    bbStop2: TBitBtn;
    leEverage1: TLabeledEdit;
    leEverage2: TLabeledEdit;
    Panel1: TPanel;
    GroupBox4: TGroupBox;
    BitBtn4: TBitBtn;
    rgZoom: TRadioGroup;
    GroupBox5: TGroupBox;
    cbAutoScaleX: TCheckBox;
    cbAutoScaleY: TCheckBox;
    leYmin: TLabeledEdit;
    leYmax: TLabeledEdit;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    ChartChetImp: TChartEx;
    Series1: TFastLineSeries;
    Label1: TLabel;
    Label2: TLabel;
    Panel2: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    ShapeCalibr: TShape;
    Panel3: TPanel;
    btnPanVisible: TBitBtn;
    BitBtn1: TBitBtn;
    Panel4: TPanel;
    bCancel: TButton;
    bOK: TButton;
    leEverage3: TLabeledEdit;
    bbStop3: TBitBtn;
    bbStart3: TBitBtn;
    leTimeRun3: TLabeledEdit;
    leP3: TLabeledEdit;
    leEverage4: TLabeledEdit;
    bbStop4: TBitBtn;
    bbStart4: TBitBtn;
    leTimeRun4: TLabeledEdit;
    leP4: TLabeledEdit;
    leEverage5: TLabeledEdit;
    bbStop5: TBitBtn;
    bbStart5: TBitBtn;
    leTimeRun5: TLabeledEdit;
    leP5: TLabeledEdit;
    cb1: TCheckBox;
    cb2: TCheckBox;
    cb3: TCheckBox;
    cb4: TCheckBox;
    cb5: TCheckBox;
    Memo1: TMemo;
    label9: TLabel;
    procedure bCancelClick(Sender: TObject);
    procedure rgZoomClick(Sender: TObject);
    procedure bbStart1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbStart2Click(Sender: TObject);
    procedure bbStop1Click(Sender: TObject);
    procedure bbStop2Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure cbAutoScaleXClick(Sender: TObject);
    procedure cbAutoScaleYClick(Sender: TObject);
    procedure leYmaxEnter(Sender: TObject);
    procedure leYmaxExit(Sender: TObject);
    procedure leYminEnter(Sender: TObject);
    procedure leYminExit(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure btnPanVisibleClick(Sender: TObject);
    procedure bbStart3Click(Sender: TObject);
    procedure bbStart4Click(Sender: TObject);
    procedure bbStart5Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    f1, f2, f3, f4, f5: boolean;
//    CountPoints: integer;
//    Sum: cardinal;
    Xnow, oldAnsDate: TDateTime;
    ThrData1: ThrData;
    ThrData1Stopped: Boolean;
    np: integer;
    FPort: TMustComPort;
    procedure SetPort(const Value: TMustComPort);
    procedure UpDateZoom;
    function fOneCalib(x1,x2: double; y1,y2: double): TKoeff;
  public
    k, b: double;
    fList: TCalibrPointList;

    property Port: TMustComPort read FPort write SetPort;
    procedure PlotDataCalibr(Sender: TObject);
    procedure StopRun(Sender:TObject);
    procedure StartRun(Sender:TObject);

  end;

//var
//  FCalibr: TFCalibr;

implementation

{$R *.dfm}

procedure TFCalibr.StartRun(Sender: TObject);
var
  TimeRun: integer;
  T0,T1: TDateTime;
begin
//  iNewFile := 0;
  oldAnsDate := now;

  ChartChetImp.Series[0].Clear;

  //Для Alarm - выход счета за пределы
{    if not FileExists(FnameAlarm) then
    begin
      FSLimits := TFileStream.Create(FnameAlarm, fmCreate or fmShareDenyWrite);
      sL := 'Data' + #9 + 'Time' + #9 + 'Schet' + #9 + 'Limit' + #13#10;
      FSLimits.WriteBuffer(sL[1], length(sL));
    end
    else
    begin
      FSLimits := TFileStream.Create(FnameAlarm, fmOpenWrite or fmShareDenyWrite);
      FSLimits.Seek(0, soFromEnd);
    end;
 }
  np := 0;
 try
  TimeRun := 100;
  if f1 then
    TimeRun := StrToint(leTimeRun1.Text);
  if f2 then
    TimeRun := StrToint(leTimeRun2.Text);
  if f3 then
    TimeRun := StrToint(leTimeRun3.Text);
  if f4 then
    TimeRun := StrToint(leTimeRun4.Text);
  if f5 then
    TimeRun := StrToint(leTimeRun5.Text);
  except
  on e: exception do
    raise Exception.Create('Time run must be integer: ' + e.message);
  end;
  ThrData1Stopped := False;
  bbStart1.Enabled := false;
  bbStart2.Enabled := false;
  bbStart3.Enabled := false;
  bbStart4.Enabled := false;
  bbStart5.Enabled := false;
  ShapeCalibr.Brush.Color := clRed;
  ThrData1 := ThrData.Create(FPort,  2000, false);
  ThrData1.OnGetData := PlotDataCalibr;
  ThrData1.OnTerminate := StopRun;
  ThrData1.TimeRunSecs := TimeRun;//*1000;
  ThrData1.TtimerMilliSecs := 1000; //Брать из фрейма???? Round(TTimer*1000);

  if FPort.Active then
   label3.Caption := 'StartThread'
   else label3.Caption := 'FPort not Active';
  Application.ProcessMessages;
  Sleep(1);

  ThrData1.Start;
  cbAutoScaleY.Checked := true;
  rgZoom.ItemIndex := 2;//3;
  T0 := now;
  T1 := IncSecond(T0, TimeRun);
  ChartChetImp.BottomAxis.SetMinMax(T0, T1);

end;

procedure TFCalibr.bbStart1Click(Sender: TObject);
begin
  f1 := true;
  f2 := false;
  f3 := false;
  f4 := false;
  f5 := false;
  StartRun(Sender);
  leEverage1.Text := '';
end;

procedure TFCalibr.bbStart2Click(Sender: TObject);
begin
  f2 := true;
  f1 := false;
  f3 := false;
  f4 := false;
  f5 := false;
  StartRun(Sender);
  leEverage2.Text := '';
end;

procedure TFCalibr.bbStart3Click(Sender: TObject);
begin
  f1 := false;
  f2 := false;
  f3 := true;
  f4 := false;
  f5 := false;
  StartRun(Sender);
  leEverage3.Text := '';
end;

procedure TFCalibr.bbStart4Click(Sender: TObject);
begin
  f1 := false;
  f2 := false;
  f3 := false;
  f4 := true;
  f5 := false;
  StartRun(Sender);
  leEverage4.Text := '';
end;

procedure TFCalibr.bbStart5Click(Sender: TObject);
begin
  f1 := false;
  f2 := false;
  f3 := false;
  f4 := false;
  f5 := true;
  StartRun(Sender);
  leEverage5.Text := '';

end;

procedure TFCalibr.bbStop1Click(Sender: TObject);
begin
//  bbStop1.caption := bbStop1.caption + '+';
  if (not ThrData1Stopped) and (ThrData1<> nil) then
  begin
    ThrData1Stopped := True;
    ThrData1.Terminate; //вместо флага fStop в однопоточной проге
    ThrData1.WaitFor;
    FreeAndNil(ThrData1);
  end;

end;

procedure TFCalibr.bbStop2Click(Sender: TObject);
begin
//  if ThrData1<> nil then
  if (not ThrData1Stopped) and (ThrData1<> nil) then
  begin
    ThrData1Stopped := True;
    ThrData1.Terminate; //вместо флага fStop в однопоточной проге
    ThrData1.WaitFor;
    FreeAndNil(ThrData1);
  end;

end;

procedure TFCalibr.bCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TFCalibr.BitBtn1Click(Sender: TObject);
var
  x1, x2, y1, y2: double;
  p, PointCopy: TCalibrPoint;
  i: Integer;
  K: TKoeff;
begin
//очистить лист калибровки
   fList.Clear;
   memo1.Clear;
// заполнить лист калибровки точками с галочками!!
  if cb1.Checked then
  begin
    p.k := 1;
    p.b := 1;
    if (TryStrToFloat(leP1.Text, p.Plotn, FS) and TryStrToFloat(leEverage1.Text, p.Schet, FS))
    then fList.Add(p)
    else
    begin
      ShowMessage('В окне плотность и/или средний счет не числовое значение 1 строка! Коэффициенты не вычислены!!!');
      Exit;
    end;
  end;
  if cb2.Checked then
  begin
    if (TryStrToFloat(leP2.Text, p.Plotn, FS) and TryStrToFloat(leEverage2.Text, p.Schet, FS))
    then fList.Add(p)
    else
    begin
      ShowMessage('В окне плотность и/или средний счет не числовое значение 2  строка! Коэффициенты не вычислены!!!');
      Exit;
    end;
  end;
  if cb3.Checked then
  begin
    if (TryStrToFloat(leP3.Text, p.Plotn, FS) and TryStrToFloat(leEverage3.Text, p.Schet, FS))
    then fList.Add(p)
    else
    begin
      ShowMessage('В окне плотность и/или средний счет не числовое значение 3  строка! Коэффициенты не вычислены!!!');
      Exit;
    end;
  end;
  if cb4.Checked then
  begin
    if (TryStrToFloat(leP4.Text, p.Plotn, FS) and TryStrToFloat(leEverage4.Text, p.Schet, FS))
    then fList.Add(p)
    else
    begin
      ShowMessage('В окне плотность и/или средний счет не числовое значение 4 строка! Коэффициенты не вычислены!!!');
      Exit;
    end;
  end;
  if cb5.Checked then
  begin
    if (TryStrToFloat(leP5.Text, p.Plotn, FS) and TryStrToFloat(leEverage5.Text, p.Schet, FS))
    then fList.Add(p)
    else
    begin
      ShowMessage('В окне плотность и/или средний счет не числовое значение 5 строка! Коэффициенты не вычисленны!!!');
      Exit;
    end;
  end;
//еслт точек будет больше 5ти - загнать всё в массивы и ходить по i

  if fList.Count < 2 then
  begin
    ShowMessage('Должны быть отмечены хотя бы 2 точки! Коэффициенты не вычислены!!!');
    Exit;
  end;
//сортировка списка по счету (Schet) чтобы потом проверять в какую область попал счет и какие коэффициенты брать
  fList.Sort;
//рассчитать коэф-ты и дозаполнить лист калибровки

  for i := 0 to fList.Count-2 do
  begin
    K := fOneCalib(fList[i].Schet, fList[i+1].Schet, fList[i].Plotn, fList[i+1].Plotn);

    PointCopy := fList[i];
    PointCopy.k := K.k;
    PointCopy.b := K.b;
    fList[i] := PointCopy;
    //fList[i].k := 5;// K.k;
    //fList[i].b := K.b;
    if (i=fList.Count-2) then
    begin
    PointCopy := fList[i+1];
    PointCopy.k := K.k;
    PointCopy.b := K.b;
    fList[i+1] := PointCopy;
    end;

    Memo1.Lines.Add(Format('k%d=%.2f, b%d=%.2f', [i+1, fList[i].k, i+1, fList[i].b]));
  end;

end;

function TFCalibr.fOneCalib(x1, x2: double; y1, y2: double): TKoeff;
var
  K: TKoeff;
begin
// это для 2х точек калибровки
  if (x1=x2) then
    begin
      ShowMessage('Различие в значениях среднего слишком малы. Коэффициенты не вычислены!!!');
      Exit;
    end;
  K.k := (y2-y1)/(x2-x1);
  K.b := y1-K.k*x1;
 //       Label2.Caption := Format('%.2f; b = %.2f', [k, b]);
  result := K;
end;

procedure TFCalibr.BitBtn2Click(Sender: TObject);
var
  iTemp: integer;
begin
  ChartChetImp.LeftAxis.Automatic := false;
  ChartChetImp.RightAxis.Automatic := false;
  if not TryStrToInt(leYmax.Text, iTemp) then
  begin
    leYmax.Font.Color := clRed;
    Exit;
  end;
  leYmax.Font.Color := clBlack;
  ChartChetImp.LeftAxis.Maximum := iTemp;
  ChartChetImp.RightAxis.Maximum := iTemp;
  cbAutoScaleY.Checked := false;
end;

procedure TFCalibr.BitBtn3Click(Sender: TObject);
var
  iTemp: integer;
begin
  ChartChetImp.LeftAxis.Automatic := false;
  ChartChetImp.RightAxis.Automatic := false;
  if not TryStrToInt(leYmin.Text, iTemp) then
  begin
    leYmin.Font.Color := clRed;
    Exit;
  end;
  leYmin.Font.Color := clBlack;
  ChartChetImp.LeftAxis.Minimum := iTemp;
  ChartChetImp.RightAxis.Minimum := iTemp;
  cbAutoScaleY.Checked := false;
end;

procedure TFCalibr.BitBtn4Click(Sender: TObject);
begin
  ChartChetImp.UndoZoom;
end;

procedure TFCalibr.btnPanVisibleClick(Sender: TObject);
begin
  if btnPanVisible.Caption = '->' then
  begin
    btnPanVisible.Caption := '<-';
    GroupBox4.Visible := false;
  end
  else
  begin
    btnPanVisible.Caption := '->';
    GroupBox4.Visible := true;
  end;

end;

procedure TFCalibr.cbAutoScaleXClick(Sender: TObject);
begin
  if cbAutoScaleX.Checked then
  begin
    rgZoom.ItemIndex := -1;
    series1.DrawAllPoints := False;
    ChartChetImp.BottomAxis.Automatic := true;
  end
  else
  begin
    ChartChetImp.BottomAxis.Automatic := false;
  end;

end;

procedure TFCalibr.cbAutoScaleYClick(Sender: TObject);
begin
  if cbAutoScaleY.Checked then
  begin
    ChartChetImp.LeftAxis.Automatic := true;
    ChartChetImp.RightAxis.Automatic := true;
  end
  else
  begin
    ChartChetImp.LeftAxis.Automatic := false;
    ChartChetImp.RightAxis.Automatic := false;
  end;

end;


procedure TFCalibr.FormCreate(Sender: TObject);
begin
  MakeIndependentWindow(Handle);
//создание листа записей о точках калибровки TCalibrPoints сортировкой
    fList := TCalibrPointList.Create(TDelegatedComparer<TCalibrPoint>.Create(
    function(const Left, Right: TCalibrPoint): Integer
    begin
      if Left.Schet < Right.Schet then
        Result := -1
      else
      if Left.Schet > Right.Schet then
        Result := 1
      else
        Result := 0;
    end));
end;

procedure TFCalibr.FormShow(Sender: TObject);
begin
  f1 := false;
  f2 := false;
  f3 := false;
  f4 := false;
  f5 := false;
  Series1.Visible := true;
end;

procedure TFCalibr.leYmaxEnter(Sender: TObject);
begin
  bitbtn2.Default := true;

end;

procedure TFCalibr.leYmaxExit(Sender: TObject);
begin
  bitbtn2.Default := false;

end;

procedure TFCalibr.leYminEnter(Sender: TObject);
begin
  bitbtn3.Default := true;

end;

procedure TFCalibr.leYminExit(Sender: TObject);
begin
  bitbtn3.Default := false;

end;

procedure TFCalibr.PlotDataCalibr(Sender: TObject);
begin
//  ans := ThrData1.Ans;
//  label3.Caption := Format('%.2f', [ans.Time], FS) + ' сек';
//  PrBarRun.Position := Round(ans.Time);
//  DeltaT := SecondsBetween(now, TStartRun);
//  leSchet.Text := IntToStr(ans.Chet);
//  CountPoints := CountPoints + 1;
  np := np+1;
  label3.Caption := 'Plot ' + IntToStr(np);
  Application.ProcessMessages;
  Sleep(1);
  Xnow := ThrData1.Ans.TNow;
  //на графики
  ChartChetImp.Series[0].AddXY(ThrData1.Ans.TNow, ThrData1.Ans.Chet); //, '', clRed);
//  Sum := Sum + ThrData1.Ans.Chet;
  UpdateZoom;// rgZoomClick(Sender);
  oldAnsDate := ThrData1.Ans.TNow;
  label4.Caption := DateTimeToStr(ThrData1.Ans.TNow);
end;

procedure TFCalibr.rgZoomClick(Sender: TObject);
begin
  if rgZoom.ItemIndex = 0 then
  begin
    series1.DrawAllPoints := False;

    cbAutoScaleX.Checked := false;
    ChartChetImp.BottomAxis.Automatic := false;
  end;
  if rgZoom.ItemIndex = 1 then // последний час
  begin
    cbAutoScaleX.Checked := false;
    ChartChetImp.BottomAxis.Automatic := false;
    series1.DrawAllPoints := True;
  end;
{  if rgZoom.ItemIndex = 2 then //последние 10 мин
  begin
    cbAutoScaleX.Checked := false;
    ChartChetImp.BottomAxis.Automatic := false;
    series1.DrawAllPoints := True;
  end;
  if rgZoom.ItemIndex = 3 then //последняя 1 мин
  begin
    cbAutoScaleX.Checked := false;
    ChartChetImp.BottomAxis.Automatic := false;
    series1.DrawAllPoints := True;
  end;
}  UpdateZoom;

end;

procedure TFCalibr.SetPort(const Value: TMustComPort);
begin
  FPort := Value;
end;


procedure TFCalibr.StopRun(Sender: TObject);
var
  i: integer;
  CountPoints: integer;
  Sumschet: extended;
  x1, x2, y1, y2: double;
begin
//тут надо разаобраться какая кнопка запускала трид, в какой le выводить среднее
//и в какой момент делить одно на другое - после старт2???
//а если перепетают местами плоность 1 и 2го,- делить большее на меньшее????
  ShapeCalibr.Brush.Color := clLime;
  bbStart1.Enabled := true;
  bbStart2.Enabled := true;
  bbStart3.Enabled := true;
  bbStart4.Enabled := true;
  bbStart5.Enabled := true;
  Sumschet := 0;
  CountPoints := Series1.Count;

  for i := 0 to CountPoints-1 do
    begin
      Sumschet := Sumschet + Series1.YValues[i];
    end;

  label3.Caption := 'STOP RUN ' + IntToSTr(CountPoints)+ 'Sum ' + FloatToStr(SumSchet);
  Application.ProcessMessages;
  Sleep(1);
  if (CountPoints <>0) then
  begin
    if f1 then
      leEverage1.Text := IntToSTr(Round(SumSChet/CountPoints));
    if f2 then
      leEverage2.Text := IntToSTr(Round(SumSChet/CountPoints));
    if f3 then
      leEverage3.Text := IntToSTr(Round(SumSChet/CountPoints));
    if f4 then
      leEverage4.Text := IntToSTr(Round(SumSChet/CountPoints));
    if f5 then
      leEverage5.Text := IntToSTr(Round(SumSChet/CountPoints));
  end;
{   // в переменную и потом поделить
 //для 2х точек!!!! калибровки
  if (leEverage1.Text <> '') and (leEverage2.Text <> '') then
  begin
    if (leP1.Text='') or(leP1.Text='') then
    begin
      ShowMessage('Не задана плотность! Коэффициенты не вычислены!!!');
      Exit;
    end
    else
    begin
      if TryStrToFloat(leP1.Text, y1) and TryStrToFloat(leP2.Text, y2) and TryStrToFloat(leEverage1.Text, x1) and TryStrToFloat(leEverage2.Text, x2) then
      begin
        k := (y2-y1)/(x2-x1);
        b := y1-k*x1;
        Label2.Caption := Format('%.2f; b = %.2f', [k, b]);
      end
      else
      begin
        ShowMessage('Не удалось преобразовать текст в числа. Коэффициенты не вычислены!!');
      end;
    end;
//    k := (StrToInt(leEverage1.Text))/(StrToInt(leEverage2.Text));
//    Label2.Caption := Format('%.2f', [k]);
  end;
 }
end;

procedure TFCalibr.UpDateZoom;
begin
  if rgZoom.ItemIndex = 0 then
  begin
  {
//    if XNow > ChartChetImp.BottomAxis.Maximum then
//      ChartChetImp.BottomAxis.SetMinMax(Date, IncMinute(XNow,10));
    ChartChetImp.BottomAxis.SetMinMax(Date, XNow);
    if FormSetup.Visible then
    begin
//      if XNow > FormSetup.ChartTempN.BottomAxis.Maximum then
//        FormSetup.ChartTempN.BottomAxis.SetMinMax(Date, IncMinute(XNow,10));
        FormSetup.ChartTempN.BottomAxis.SetMinMax(Date, XNow);
//      if XNow > FormSetup.ChartADCN.BottomAxis.Maximum then
 //       FormSetup.ChartADCN.BottomAxis.SetMinMax(Date, IncMinute(XNow,10));
       FormSetup.ChartADCN.BottomAxis.SetMinMax(Date, XNow);
    end;
    }
    ChartChetImp.BottomAxis.Automatic := true;
  end;

  if rgZoom.ItemIndex = 1 then // последний час
  begin
    ChartChetImp.BottomAxis.SetMinMax(IncMinute(XNow, -60), XNow);
  end;
{  if rgZoom.ItemIndex = 2 then //последние 10 мин
  begin
    ChartChetImp.BottomAxis.SetMinMax(IncMinute(XNow, -10), XNow);
  end;
  if rgZoom.ItemIndex = 3 then //последние 10 мин
  begin
    ChartChetImp.BottomAxis.SetMinMax(IncMinute(XNow, -1), XNow);
  end;
}//  if rgZoom.ItemIndex = 4 then //последняя 1 мин
  if rgZoom.ItemIndex = 2 then //последняя 1 мин
  begin
  //ничего не делать, чтобы не сбить zoom пользователя мышкой
  end;

end;

end.
