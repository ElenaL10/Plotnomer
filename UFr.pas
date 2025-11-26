unit UFr;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  VCLTee.TeEngine, Vcl.ExtCtrls, VCLTee.TeeProcs, VCLTee.Chart, UTeeChartEx,
  Vcl.Menus, Vcl.ComCtrls, Vcl.Buttons, UNastrFr, UMustComPort, UFS, UThrData, DateUtils,
  VCLTee.Series, UCalibr, UCalibrPoint;

type
  TFramePlotnomer = class(TFrame)
    COM: TGroupBox;
    ShapeCOM: TShape;
    cbPorts: TComboBox;
    btnConnect: TButton;
    btnDisconnect: TButton;
    StatusBar1: TStatusBar;
    GroupBox3: TGroupBox;
    ShapeRun: TShape;
    btnStart: TBitBtn;
    btnStop: TBitBtn;
    Panel1: TPanel;
    GroupBox4: TGroupBox;
    ChartChetImp: TChartEx;
    PopupMenu1: TPopupMenu;
    SHowHidememo1: TMenuItem;
    ShowhideGraf1: TMenuItem;
    ShapeHi: TShape;
    ShapeLow: TShape;
    Label4: TLabel;
    Label5: TLabel;
    Panel2: TPanel;
    bbtnSetup: TBitBtn;
    BitBtn4: TBitBtn;
    rgZoom: TRadioGroup;
    GroupBox5: TGroupBox;
    cbAutoScaleX: TCheckBox;
    cbAutoScaleY: TCheckBox;
    leYmin: TLabeledEdit;
    leYmax: TLabeledEdit;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Panel3: TPanel;
    leTime: TLabeledEdit;
    leFileName: TLabeledEdit;
    BitBtn1: TBitBtn;
    TimerNow: TTimer;
    Series1: TFastLineSeries;
    LabeledEdit1: TLabeledEdit;
    lePlotn: TLabeledEdit;
    bbtnCalibr: TBitBtn;
    leRepaint: TLabeledEdit;
    btnOkRepaint: TBitBtn;
    Panel4: TPanel;
    Label6: TLabel;
    GroupBox2: TGroupBox;
    Label7: TLabel;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    lFN: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    leTimeRun: TLabeledEdit;
    btnOkTimeRun: TBitBtn;
    PrBarRun: TProgressBar;
    cbContinios: TCheckBox;
    GroupBox6: TGroupBox;
    Label8: TLabel;
    Button1: TButton;
    leSchet: TLabeledEdit;
    btnPanVisible: TBitBtn;
    TimerStart: TTimer;
    Memo1: TMemo;
    procedure bbtnSetupClick(Sender: TObject);
    procedure btnConnectClick(Sender: TObject);
    procedure btnDisconnectClick(Sender: TObject);
    procedure btnStartClick(Sender: TObject);
    procedure leTimeRunChange(Sender: TObject);
    procedure btnStopClick(Sender: TObject);
    procedure leRepaintChange(Sender: TObject);
    procedure btnOkTimeRunClick(Sender: TObject);
    procedure btnOkRepaintClick(Sender: TObject);
    procedure ShowHideMemo1Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure WMPowerBroadcast(var Msg: TMessage); message WM_POWERBROADCAST;
    procedure cbPortsDropDown(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure rgZoomClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure cbAutoScaleXClick(Sender: TObject);
    procedure cbAutoScaleYClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure leTimeRunEnter(Sender: TObject);
    procedure leTimeRunExit(Sender: TObject);
    procedure leRepaintEnter(Sender: TObject);
    procedure leRepaintExit(Sender: TObject);
    procedure leYmaxEnter(Sender: TObject);
    procedure leYmaxExit(Sender: TObject);
    procedure leYminEnter(Sender: TObject);
    procedure leYminExit(Sender: TObject);
    procedure TimerNowTimer(Sender: TObject);
    procedure cbContiniosClick(Sender: TObject);
    procedure bbtnCalibrClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure btnPanVisibleClick(Sender: TObject);
    procedure TimerStartTimer(Sender: TObject);

  private
    fFirstOpen: boolean;
    fRun: boolean; //=true - была послана START прибору, = false - была послана STOP прибору
    FPort: TMustComPort;
    maskFile: string;
    TimeRun: integer; //Макс время сбора данных
    Ttimer: double;//частота запроса данных, сек
    Fname, FnameAlarm: string;  //имя файла для записи данных - изменить автоматически через сутки
    TStartRun: TDateTime;
    FSData,   FSLimits: TFileStream;
    Dir: string; //папка для данных
//    iNewFile: integer; //количество новых файлов при переходе через dtNewFileName из ini (сутки 86400сек)
    dtNewFileName: integer;//дельта времени через которое ноый файл создать
    Xnow: TDateTime;
    oldAnsDate: TDateTime;
    iniCOM: string;

    procedure UpdateZoom; //для проверки перехода 0ч0мин - создать новый файл
    procedure CalibrOkClick(Sender: TObject);
    procedure CalibrCancelClick(Sender: TObject);
    procedure CalibrOnClose(Sender: TObject; var Action: TCloseAction);
  public
    FormSetup: TFormSetup;
    FCalibr: TFCalibr;
    ThrData1: ThrData;
    TimeOut: integer;
    HiLimit, LowLimit: integer; //пределы счета
    Koeff, bKoeff: double; //коэф пересчета стчет в плотность  =kcal: double; //коэффициент калибровки
    CalibrPanVisible: boolean;
    CalibrYmaxLE, CalibrYminLE: string;
    CalibrPl1, CalibrPl2, CalibrPl3, CalibrPl4, CalibrPl5: string;
    CalibrT1, CalibrT2, CalibrT3, CalibrT4, CalibrT5: string;
    CalibrSchet1, CalibrSchet2, CalibrSchet3, CalibrSchet4, CalibrSchet5: string;
    CalibrCB1, CalibrCB2, CalibrCB3, CalibrCB4, CalibrCB5: boolean;
    CalibrrgZoom: integer;
    fPanVisible: boolean;
    sYmaxLE, sYminLE, sRepaint: string;
    IrgZoom: integer;
    fListFrame: TCalibrPointList;    //список коэф пересчета стчет в плотность  =kcal: double; //коэффициент калибровки в разных промежутках счета

    constructor Create(AOwner: TComponent); override;
    procedure EnDis;
    procedure StopRun(Sender: TObject);
    procedure PlotData(Sender: TObject);
    procedure SaveIniFr;
    procedure LoadIniFr;
    procedure OpenFileOnChart(FN: string);
    procedure RecAlarm(TimeN:TTime; Schet: integer; Lim:string);
  end;

implementation
uses UApvByteArrayUtils, IniFiles;

{$R *.dfm}
procedure TFramePlotnomer.bbtnCalibrClick(Sender: TObject);
var
  i: integer;
begin
  //остановить сбор данных, если он идёт
  if ThrData1<> nil then
  begin
    ThrData1.Terminate; //вместо флага fStop в однопоточной проге
    ThrData1.WaitFor;
    FreeAndNil(ThrData1);
    StatusBar1.SimpleText := {StatusBar1.SimpleText + }' Save to file: ' + Fname;
  end;

  btnStart.Enabled := false;
  btnStop.Enabled := false;
  //Показать форму калировки
  FCalibr.Port := FPort;
  FCalibr.GroupBox4.Visible := CalibrPanVisible;
  FCalibr.leYmax.Text := CalibrYmaxLE;
  FCalibr.leYmin.Text := CalibrYminLE;
  FCalibr.rgZoom.ItemIndex := CalibrrgZoom;
  FCalibr.leP1.Text := CalibrPl1;
  FCalibr.leP2.Text := CalibrPl2;
  FCalibr.leP3.Text := CalibrPl3;
  FCalibr.leP4.Text := CalibrPl4;
  FCalibr.leP5.Text := CalibrPl5;
  FCalibr.leTimeRun1.Text := CalibrT1;
  FCalibr.leTimeRun2.Text := CalibrT2;
  FCalibr.leTimeRun3.Text := CalibrT3;
  FCalibr.leTimeRun4.Text := CalibrT4;
  FCalibr.leTimeRun5.Text := CalibrT5;
  FCalibr.leEverage1.Text := CalibrSchet1;
  FCalibr.leEverage2.Text := CalibrSchet2;
  FCalibr.leEverage3.Text := CalibrSchet3;
  FCalibr.leEverage4.Text := CalibrSchet4;
  FCalibr.leEverage5.Text := CalibrSchet5;
  FCalibr.cb1.Checked :=  CalibrCB1;
  FCalibr.cb2.Checked :=  CalibrCB2;
  FCalibr.cb3.Checked :=  CalibrCB3;
  FCalibr.cb4.Checked :=  CalibrCB4;
  FCalibr.cb5.Checked :=  CalibrCB5;
  //FCalibr.Label2.Caption := Format('%.2f; b = %.2f', [Koeff, bKoeff]);

  if CalibrPanVisible then
  begin
    FCalibr.btnPanVisible.Caption := '->';
  end
  else
  begin
    FCalibr.btnPanVisible.Caption := '<-';
  end;

  FCalibr.fList.Clear;
  for i := 0 to fListFrame.Count-1 do
    begin
      FCalibr.fList.Add(fListFrame[i]);
    end;


  if FCalibr.WindowState = wsMinimized then
    FCalibr.WindowState := wsNormal
  else
    FCalibr.Show;

end;

procedure TFramePlotnomer.bbtnSetupClick(Sender: TObject);
begin
  //открыть форму, в которой менять настройки
//  FormSetup.Show;
  if FormSetup.WindowState = wsMinimized then
    FormSetup.WindowState := wsNormal
  else
    FormSetup.Show;

  UpdateZoom;
end;

procedure TFramePlotnomer.BitBtn1Click(Sender: TObject);
var
  s: ansistring;
  i: integer;
  FNameExist: boolean;
begin
  if MessageDlg('Создать новый файл?', mtWarning, mbYesNo, 0 ) = mrYes then
  begin
    DateTimeToString(Fname, 'dd-mm-yyyy', Now);
    Fname := Dir + maskFile + Fname + '.csv';

    if FileExists(Fname) then
    begin
      FNameExist := true;
      i := 0;
      while FNameExist do
      begin
        i := i + 1;
        if FileExists(ChangeFileExt(Fname, '') + '_' + IntToStr(i) +'.csv') then
          FNameExist := True
        else
          FNameExist := False;
      end;
      Fname := ChangeFileExt(Fname, '') + '_' + IntToStr(i) +'.csv';
    end;

  //  else
  ///    begin
  ///      Fname := ChangeFileExt(Fname, '')+'.csv';
  ///    end;
  //  Fname := ChangeFileExt(Fname, '') + '_' + IntToStr(i) +'.csv';
    if FSData<>nil then
      FreeAndNil(FSData);

    FSData := TFileStream.Create(Fname, fmCreate);
    s := 'Time' + #9 + 'SekTime(s)' + #9+ #9 + 'Temp' + #9 + 'ADC' + #9 + 'Schet' + #9 + #9 + 'Density (Schet*Koeff +b)' + #13#10;
    FSData.WriteBuffer(s[1], length(s));
    leFileName.Text := ExtractFileName(Fname);
    end;
end;

procedure TFramePlotnomer.BitBtn2Click(Sender: TObject);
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

procedure TFramePlotnomer.BitBtn3Click(Sender: TObject);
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

procedure TFramePlotnomer.BitBtn4Click(Sender: TObject);
begin
  ChartChetImp.UndoZoom;
  FormSetup.ChartTempN.UndoZoom;
//  FormSetup.ChartADCN.UndoZoom;
end;

procedure TFramePlotnomer.btnConnectClick(Sender: TObject);
var
  s: RawByteString;
  buf: RawByteString;
  sz: integer;
begin
  ChartChetImp.Title.Visible := true;
//  ChartTemp.Title.Visible := true;
//  ChartADC.Title.Visible := true;

  FPort.PortName := cbPorts.Text;
  FPort.dcbBaudRate := 9600; //115200;// 9600;
 // FPort.dcbByteSize := 8;
//  FPort.dcbParity := 0;
//  FPort.dcbStopBits := 1;//2;
  FPort.Active := True;
  EnDis;

  if fFirstOpen then
  begin
//    rgZoom.ItemIndex := 2;
  end;
//  if fFirstOpen then
  if ( not fRun) then
  begin
    fRun := true;
    s := 'START';
    FPort.Lock;
    try
      FPort.SendData(@s[1], length(s));
     // if cbShowMemo.Checked then
        //MemoRecv.Lines.Add('Send: [ ' + s + ' ]');
      sz := 9;
      SetLength(s, sz);
      if Fport.RecieveDataWait(@(s[1]), sz, TimeOut) = icp_ok then
      begin
       // if cbShowMemo.Checked then
         // MemoRecv.Lines.Add('Get: [ ' + ByteArrayAsString(@(s[1]), sz)  +  ' ]');
      end
      else
       begin
        //if cbShowMemo.Checked then
         // MemoRecv.Lines.Add('No response on start!');
      end;
    finally
      FPort.Unlock;
    end;
  end;
//  else
  if not fFirstOpen then
  begin
    btnStart.Click;
  end;

  if Fport.Active then
  begin
    bbtnSetup.SetFocus; //.Default := true;
    fFirstOpen := false;
//    FormSetup.Show;
  end;
end;

procedure TFramePlotnomer.btnDisconnectClick(Sender: TObject);
var
  s: RawByteString;
  buf: RawByteString;
  sz: integer;
begin
  if ThrData1<>nil then
    btnStop.Click;

  fRun := false;
  s := 'STOP';
  fPort.Lock;
  try
    FPort.SendData(@s[1], length(s));
    //if cbShowMemo.Checked then
      //MemoRecv.Lines.Add('[ ' + s + ' ]=>');
    sz := 9;
    SetLength(s, sz);
    if Fport.RecieveDataWait(@(s[1]), sz, TimeOut) = icp_ok then
    begin
      //if cbShowMemo.Checked then
        //MemoRecv.Lines.Add('Get: [ ' + ByteArrayAsString(@(s[1]), sz)  +  ' ]');
    end
    else
     begin
      //if cbShowMemo.Checked then
       // MemoRecv.Lines.Add('No response on stop!');
    end;
  finally
    FPort.Unlock;
    EnDis;
  end;


  FPort.Active := False;
  EnDis;
end;

procedure TFramePlotnomer.btnOkRepaintClick(Sender: TObject);
begin
  try
    Ttimer := StrToFloat(leRepaint.Text, FS);
  except
  on e: exception do
    raise Exception.Create('Time must be float (Desimal Separator = ","): ' + e.message);
  end;
  leRepaint.Font.Color := clBlack;
  btnOkRepaint.Font.Color := clBlack;

  if ThrData1<>nil then
    ThrData1.TtimerMilliSecs := Round(TTimer*1000);
end;

procedure TFramePlotnomer.btnOkTimeRunClick(Sender: TObject);
var
  xmax, xmin: TDateTime;//double;
begin
  try
    TimeRun := StrToint(leTimeRun.Text);
  except
  on e: exception do
    raise Exception.Create('Time run must be integer: ' + e.message);
  end;
  leTimeRun.Font.Color := clBlack;
  btnOkTimeRun.Font.Color := clBlack;

  xmin := now;
  xmax := IncSecond(now, TimeRun);
  ChartChetImp.BottomAxis.Maximum := xmax;
  ChartChetImp.BottomAxis.Minimum := xmin;
  FormSetup.ChartTempN.BottomAxis.Maximum := xmax;
  FormSetup.ChartTempN.BottomAxis.Minimum := xmin;
//  FormSetup.ChartADCN.BottomAxis.Maximum := xmax;
//  FormSetup.ChartADCN.BottomAxis.Minimum := xmin;

  PrBarRun.Max :=  TimeRun;
  if ThrData1<>nil then
    ThrData1.TimeRunSecs := TimeRun;
end;

procedure TFramePlotnomer.btnPanVisibleClick(Sender: TObject);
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

procedure TFramePlotnomer.btnStartClick(Sender: TObject);
var
  s, sL: ansistring;
  sTemp: string;
begin
//  iNewFile := 0;
  oldAnsDate := now;

  if cbContinios.Checked then
//    PrBarRun.Style := pbstMarquee
    PrBarRun.Visible := false
  else begin
//    PrBarRun.Style := pbstNormal;
    PrBarRun.Visible := true;
    PrBarRun.Min := 0;
    PrBarRun.Max := TimeRun;
  end;

  if FSData<>nil then
    FreeAndNil(FSData);
  if FSLimits<>nil then
    FreeAndNil(FSLimits);

  btnOkTimeRun.Click;
  btnOkRepaint.Click;

  ChartChetImp.Series[0].Clear;
  FormSetup.ChartTempN.Series[0].Clear;
//  FormSetup.ChartADCN.Series[0].Clear;
  FormSetup.ChartTempN.Series[1].Clear;
  FormSetup.ChartTempN.Series[2].Clear;

  if not FileExists(Fname) then
  begin
    FSData := TFileStream.Create(Fname, fmCreate);
    s := 'Time' + #9+ 'SekTime(s)' + #9 + #9 + 'Temp' + #9 + 'ADC' + #9 + 'Schet' + #9 + #9 + 'Density (Schet*Koeff+b)' + #13#10;
    FSData.WriteBuffer(s[1], length(s));
  end
  else
  begin
    OpenFileOnChart(Fname);
    FSData := TFileStream.Create(Fname, fmOpenWrite);
    FSData.Seek(0, soFromEnd);
  end;

  //Для Alarm - выход счета за пределы
    if not FileExists(FnameAlarm) then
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


  btnStart.Enabled := false;
  ShapeRun.Brush.Color := clLime;
  Button1.Enabled := false;
  ThrData1 := ThrData.Create(FPort,  TimeOut, cbContinios.Checked);
  ThrData1.OnGetData := PlotData;
  ThrData1.OnTerminate := StopRun;
  ThrData1.TimeRunSecs := TimeRun;
  ThrData1.TtimerMilliSecs := Round(TTimer*1000);
  ThrData1.Start;
  cbAutoScaleY.Checked := true;
//  rgZoom.ItemIndex := 3;

  cbContinios.Enabled := false;
end;

procedure TFramePlotnomer.btnStopClick(Sender: TObject);
begin
  if ThrData1<> nil then
  begin
    ThrData1.Terminate; //вместо флага fStop в однопоточной проге
    ThrData1.WaitFor;
    FreeAndNil(ThrData1);
    StatusBar1.SimpleText := {StatusBar1.SimpleText + }' Save to file: ' + Fname;
  end;
end;

procedure TFramePlotnomer.Button1Click(Sender: TObject);
begin
  maskFile := InputBox('Маска файла данных', 'Введите новую маску файла:', maskFile);
  label8.Caption := maskFile;
  Bitbtn1.Click;
end;

procedure TFramePlotnomer.CalibrCancelClick(Sender: TObject);
begin
  FCalibr.Close;
  btnStart.Enabled := true;
  btnStop.Enabled := true;

  btnStart.Click;
end;

procedure TFramePlotnomer.CalibrOkClick(Sender: TObject);
var
   i: integer;
begin
//  Koeff := FCalibr.k;
//  bKoeff := FCalibr.b;
//коэффициенты - теперь тут:  FCalibr.fList, Количество FCalibr.fList.Count -1. (в последнюю строку k и b предпослежней строки - потому что все что справа надо на эти коэфф-ты *)
//какой коэф-т берем ИЗ fListFrame  - в зависимиоси от полученного счета - fListFrame.Schet, а не  FCalibr.fList.Schet -тут каждый раз изменяетс, в fListFrame- только по кнопке ок
  fListFrame.Clear;
  for i := 0 to FCalibr.fList.Count-1 do
    begin
      fListFrame.Add(FCalibr.fList[i]);
    end;

  FCalibr.Close;
//  label6.Caption := 'Калибровочный коэффициент k = ' + Format('%.2f', [Koeff]) + Format('; b = %.2f', [bKoeff]);
  btnStart.Enabled := true;
  btnStop.Enabled := true;
end;

procedure TFramePlotnomer.CalibrOnClose(Sender: TObject; var Action: TCloseAction);
var
  i: integer;
begin
  btnStart.Enabled := true;
  btnStop.Enabled := true;
  CalibrPanVisible := FCalibr.GroupBox4.Visible;
  CalibrYmaxLE := FCalibr.leYmax.Text;
  CalibrYminLE := FCalibr.leYmin.Text;
  CalibrrgZoom := FCalibr.rgZoom.ItemIndex;
  CalibrPl1 := FCalibr.leP1.Text;
  CalibrPl2 := FCalibr.leP2.Text;
  CalibrPl3 := FCalibr.leP3.Text;
  CalibrPl4 := FCalibr.leP4.Text;
  CalibrPl5 := FCalibr.leP5.Text;
  CalibrT1 := FCalibr.leTimeRun1.Text;
  CalibrT2 := FCalibr.leTimeRun2.Text;
  CalibrT3 := FCalibr.leTimeRun3.Text;
  CalibrT4 := FCalibr.leTimeRun4.Text;
  CalibrT5 := FCalibr.leTimeRun5.Text;
  CalibrSchet1 := FCalibr.leEverage1.Text;
  CalibrSchet2 := FCalibr.leEverage2.Text;
  CalibrSchet3 := FCalibr.leEverage3.Text;
  CalibrSchet4 := FCalibr.leEverage4.Text;
  CalibrSchet5 := FCalibr.leEverage5.Text;
  CalibrCB1 := FCalibr.cb1.Checked;
  CalibrCB2 := FCalibr.cb2.Checked;
  CalibrCB3 := FCalibr.cb3.Checked;
  CalibrCB4 := FCalibr.cb4.Checked;
  CalibrCB5 := FCalibr.cb5.Checked;
end;

procedure TFramePlotnomer.cbPortsDropDown(Sender: TObject);
begin
  cbPorts.Clear;
  GetCommPortNames(cbPorts.Items, ['\BthModem']);
  cbPorts.ItemIndex := 0;

end;

procedure TFramePlotnomer.cbAutoScaleXClick(Sender: TObject);
begin
  if cbAutoScaleX.Checked then
  begin
    rgZoom.ItemIndex := -1;
    series1.DrawAllPoints := False;
    ChartChetImp.BottomAxis.Automatic := true;
////    if FormSetup.Visible then
////    begin
      FormSetup.series1.DrawAllPoints := False;
      FormSetup.series2.DrawAllPoints := False;
      FormSetup.series3.DrawAllPoints := False;
      FormSetup.ChartTempN.BottomAxis.Automatic := true;
//      FormSetup.series2.DrawAllPoints := False;
//      FormSetup.ChartADCN.BottomAxis.Automatic := true;
////    end;
  end
  else
  begin
    ChartChetImp.BottomAxis.Automatic := false;
////    if FormSetup.Visible then
////    begin
      FormSetup.ChartTempN.BottomAxis.Automatic := false;
//      FormSetup.ChartADCN.BottomAxis.Automatic := false;
////    end;
  end;
end;

procedure TFramePlotnomer.cbAutoScaleYClick(Sender: TObject);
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

procedure TFramePlotnomer.cbContiniosClick(Sender: TObject);
begin
  if cbContinios.Checked then
  begin
    leTimeRun.Enabled := false;
    btnOkTimeRun.Enabled := false;
  end
  else
  begin
    leTimeRun.Enabled := true;
    btnOkTimeRun.Enabled := true;
  end;
end;

constructor TFramePlotnomer.Create(AOwner: TComponent);
var
  slFN: TStringList;
  sD, s1: string;
begin
  inherited;
  FPort := TMustComPort.Create(Self);
  fFirstOpen := true;
  fRun := false;

  TimeOut := 1200; // из Ini-file
  maskFile := 'data_';
  Ttimer := 1.0; //время обновления
  TimeRun := 100; //макс время сбора данных
  dtNewFileName := 86400;
  XNow := now;
  Koeff := 1.0;
  bKoeff := 1.0;
//  rgZoom.ItemIndex := 0;


  Dir := ExtractFilePath(Application.ExeName) + 'data\'; //->Ini

  if not DirectoryExists(Dir) then
    CreateDir(Dir);

  DateTimeToString(Fname, 'dd-mm-yyyy', Now);
  Fname := Dir + maskFile + Fname + '.csv';
  FnameAlarm := Dir + 'Alarm.csv';

  cbPorts.Clear;
  GetCommPortNames(cbPorts.Items, ['\BthModem']);

  fListFrame := TCalibrPointList.Create();
  LoadIniFr;

  slFN := TStringList.Create;
  try
    slFN.StrictDelimiter := true;
    slFN.Delimiter := '_';
    slFN.DelimitedText := Fname;
    DateTimeToString(sD, 'dd-mm-yyyy', Now);
    s1 := Copy(slFN[1],1,10);
    if (s1 <> sD) then
    begin
      DateTimeToString(Fname, 'dd-mm-yyyy', Now);
      Fname := Dir + maskFile + Fname + '.csv';
      leFileName.Text := ExtractFileName(Fname);
    end;
  finally
    slFN.Free;
  end;

  ChartChetImp.Title.Visible := true;
  ChartChetImp.Series[0].Color := clBlue;

  FCalibr := TFCalibr.Create(Application);//.MainForm);//self);
  FCalibr.bOK.OnClick := CalibrOkClick;
  FCalibr.bCancel.OnClick := CalibrCancelClick;
  FCalibr.OnClose := CalibrOnClose;

  FormSetup := TFormSetup.Create(Application);
  FormSetup.Port := FPort;
//  FormSetup.HiLimit := 0;
//  FormSetup.LowLimit := 0;

  ChartChetImp.RightAxis.Visible := true;
//  ShowMessage('Порт4 ' + iniCOM);

  TimerStart.Enabled := true;

end;

procedure TFramePlotnomer.EnDis;
begin
  btnConnect.Enabled := not FPort.Active;
  btnDisconnect.Enabled := FPort.Active;
  bbtnSetup.Enabled := FPort.Active;
  bbtnCalibr.Enabled := FPort.Active;
  btnStart.Enabled := FPort.Active;
  btnStop.Enabled := FPort.Active;
  if FPort.Active then
    ShapeCOM.Brush.Color := clLime
  else
    ShapeCOM.Brush.Color := clRed;

end;

procedure TFramePlotnomer.leRepaintChange(Sender: TObject);
begin
  leRepaint.Font.Color := clRed;
  btnOkRepaint.Font.Color := clRed;

end;

procedure TFramePlotnomer.leRepaintEnter(Sender: TObject);
begin
  btnOkRepaint.Default := true;
end;

procedure TFramePlotnomer.leRepaintExit(Sender: TObject);
begin
  btnOkRepaint.Default := false;
end;

procedure TFramePlotnomer.leTimeRunChange(Sender: TObject);
begin
  leTimeRun.Font.Color := clRed;
  btnOkTimeRun.Font.Color := clRed;
end;

procedure TFramePlotnomer.leTimeRunEnter(Sender: TObject);
begin
  btnOkTimeRun.Default := true;
end;

procedure TFramePlotnomer.leTimeRunExit(Sender: TObject);
begin
  btnOkTimeRun.Default := false;
end;

procedure TFramePlotnomer.leYmaxEnter(Sender: TObject);
begin
  bitbtn2.Default := true;
end;

procedure TFramePlotnomer.leYmaxExit(Sender: TObject);
begin
  bitbtn2.Default := false;
end;

procedure TFramePlotnomer.leYminEnter(Sender: TObject);
begin
  bitbtn3.Default := true;
end;

procedure TFramePlotnomer.leYminExit(Sender: TObject);
begin
  bitbtn2.Default := false;
end;

procedure TFramePlotnomer.N1Click(Sender: TObject);
var
  ymax: double;
begin
  ChartChetImp.LeftAxis.Automatic := false;
  ymax := StrToFloat(InputBox('Введите макс по Y','Max Y:', FloatToStr(ChartChetImp.LeftAxis.Maximum)));
  ChartChetImp.LeftAxis.Maximum := ymax;
end;

procedure TFramePlotnomer.N2Click(Sender: TObject);
var
  ymin: double;
begin
  ChartChetImp.LeftAxis.Automatic := false;
  ymin := StrToFloat(InputBox('Введите минимум по Y','Min Y:', FloatToStr(ChartChetImp.LeftAxis.Minimum)));
  ChartChetImp.LeftAxis.Minimum := ymin;
end;

procedure TFramePlotnomer.N3Click(Sender: TObject);
var
  xmax: double;
begin
  ChartChetImp.BottomAxis.Automatic := false;
  xmax := StrToFloat(InputBox('Введите макс по X','Max X:', FloatToStr(ChartChetImp.BottomAxis.Maximum)));
  ChartChetImp.BottomAxis.Maximum := xmax;
end;

procedure TFramePlotnomer.N4Click(Sender: TObject);
var
  xmin: double;
begin
  ChartChetImp.BottomAxis.Automatic := false;
  xmin := StrToFloat(InputBox('Введите минимум по X','Min X:', FloatToStr(ChartChetImp.BottomAxis.Minimum)));
  ChartChetImp.BottomAxis.Minimum := xmin;
end;

procedure TFramePlotnomer.OpenFileonChart(FN: string);
var
  sl, sl2: TStringList;
  i: integer;
  XLast, XLast1: TDateTime;
begin
  ChartChetImp.Series[0].BeginUpdate;
  FormSetup.ChartTempN.Series[0].BeginUpdate;
  FormSetup.ChartTempN.Series[1].BeginUpdate;
  FormSetup.ChartTempN.Series[2].BeginUpdate;

  ChartChetImp.Series[0].Clear;
  FormSetup.ChartTempN.Series[0].Clear;
  FormSetup.ChartTempN.Series[1].Clear;
  FormSetup.ChartTempN.Series[2].Clear;
//  FormSetup.ChartADCN.Series[0].Clear;
//  FormSetup.Series1.DrawAllPoints := false;
//  FormSetup.Series2.DrawAllPoints := false;
//  FormSetup.Series3.DrawAllPoints := false;

  sl := TStringList.Create;
  sl2 := TStringList.Create;
  try
    sl.LoadFromFile(FN);
    sl2.Delimiter := #9;
    sl2.StrictDelimiter := true;
    for i := 1 to sl.Count-1 do
    begin
      sl2.DelimitedText := sl[i];
      if sl2.Count>=7 then
      begin
        XLast := StrToDateTime(sl2[0]);
        ReplaceDate(XLast, now);
//        ChartSchet.Series[0].AddXY(StrToDateTime(sl2[0]), StrToFloat(sl2[7])); //Density
        ChartChetImp.Series[0].AddXY(XLast, StrToFloat(sl2[7]), '', clNavy); //Schet
        FormSetup.ChartTempN.Series[0].AddXY(XLast, StrToFloat(sl2[3]));
        FormSetup.ChartTempN.Series[1].AddXY(XLast, StrToFloat(sl2[4]));
        FormSetup.ChartTempN.Series[2].AddXY(XLast, StrToFloat(sl2[5]));
        //FormSetup.ChartADCN.Series[0].AddXY(XLast, StrToFloat(sl2[4]));
//        ChartChetImp.Series[0].AddXY(StrToDateTime(sl2[0]), StrToFloat(sl2[5])); //Schet
//        FormSetup.ChartTempN.Series[0].AddXY(StrToDateTime(sl2[0]), StrToFloat(sl2[3]));
//        FormSetup.ChartADCN.Series[0].AddXY(StrToDateTime(sl2[0]), StrToFloat(sl2[4]));
      end
      else
      begin
        label7.Caption := 'sl.Count=' + intToSTr(sl2.Count);
        label7.Visible := true;
      end;
    end;
  finally
    sl.Free;
    sl2.Free;
  end;

  FormSetup.cbYAutosc.Checked := true;

  ChartChetImp.Series[0].EndUpdate;
  FormSetup.ChartTempN.Series[0].EndUpdate;
  FormSetup.ChartTempN.Series[1].EndUpdate;
  FormSetup.ChartTempN.Series[2].EndUpdate;

  ChartChetImp.Repaint;
  FormSetup.ChartTempN.Repaint;

end;


procedure TFramePlotnomer.RecAlarm(TimeN: TTime; Schet: integer; Lim: string);
var
  sL, Dat: ansistring;
begin
    Dat := DateToStr(Now);
    sL := Dat + #9 + TimeToStr(TimeN) + #9 + IntToSTr(Schet) + #9 + Lim + #13#10;
    FSLimits.WriteBuffer(sL[1], length(sL));
end;

procedure TFramePlotnomer.PlotData(Sender: TObject);
var
  ans: TStructAns;
  DeltaT: double;
  s: ansistring;
  sTime: string;
  Plotn: double;
  i: integer;

begin
  ans := ThrData1.Ans;
  label3.Caption := Format('%.2f', [ans.Time], FS) + ' сек';
  PrBarRun.Position := Round(ans.Time);
  DeltaT := SecondsBetween(now, TStartRun);
  leSchet.Text := IntToStr(ans.Chet);
  //тут надо выбрать какие коэффициенты применить
  //из списка fListFrame  исходя из значения   ans.Chet
   for i := 0 to fListFrame.Count-2 do
     begin
       if (i=0) then
       begin
        if (ans.Chet <= fListFrame[i].Schet) then
        begin
          Koeff := fListFrame[i].k;
          bKoeff := fListFrame[i].b;

//          Memo1.Lines.Add(Format('Счёт=%d: k=%2f, b=%2f (i=%d)', [ans.Chet, Koeff, bKoeff, i]));
          break;
        end;
       end;

       if (fListFrame[i].Schet < ans.Chet) and (ans.Chet <= fListFrame[i+1].Schet) then
       begin
        Koeff := fListFrame[i].k;
        bKoeff := fListFrame[i].b;

//        Memo1.Lines.Add(Format('Счёт=%d: k=%2f, b=%2f (i=%d)', [ans.Chet, Koeff, bKoeff, i]));
        break;
       end;

      if (i=fListFrame.Count-2) then
       begin
        if (ans.Chet > fListFrame[i+1].Schet) then
        begin
          Koeff := fListFrame[i].k;
          bKoeff := fListFrame[i].b;

//          Memo1.Lines.Add(Format('Счёт=%d: k=%2f, b=%2f (i=%d)', [ans.Chet, Koeff, bKoeff, i]));
          break;
        end;
       end;

     end;
  //Koeff :=
  //bKoeff :=
  Plotn := ans.Chet * Koeff+bKoeff - FormSetup.PopravkaPl;
  lePLotn.Text := Format('%.2f', [Plotn]);
  FormSetup.edCh.Text := IntToStr(ans.Chet);
  FormSetup.edTemp.Text := Format('%.2f', [ans.Temp], FS);
  FormSetup.edADC.Text := Format('%.2f', [ans.ADC], FS);

  Xnow := ans.TNow;
  //на графики
//  ChartChetImp.Series[0].AddXY(ans.Time, ans.Chet, '', clRed);
//  FormSetup.ChartTempN.Series[0].AddXY(ans.Time, ans.Temp);
//  FormSetup.ChartADCN.Series[0].AddXY(ans.Time, ans.ADC);
  ChartChetImp.Series[0].AddXY(ans.TNow, Plotn, '', clNavy);
//  ChartChetImp.Series[0].AddXY(ans.TNow, ans.Chet, '', clNavy);
  FormSetup.ChartTempN.Series[0].AddXY(ans.TNow, ans.Temp);
//  FormSetup.ChartADCN.Series[0].AddXY(ans.TNow, ans.ADC);
  FormSetup.ChartTempN.Series[1].AddXY(ans.TNow, ans.ADC);
  FormSetup.ChartTempN.Series[2].AddXY(ans.TNow, ans.Chet);

  //лимиты
//  if ans.Chet < FormSetup.LowLimit then
  if Plotn < FormSetup.LowLimit then
  begin
    ShapeLow.Brush.Color := clRed;
    RecAlarm(ans.TNow, ans.Chet, 'Low');
  end
    else
    ShapeLow.Brush.Color := clLime;

//  if ans.Chet > FormSetup.HiLimit then
  if Plotn > FormSetup.HiLimit then
  begin
    ShapeHi.Brush.Color := clRed;
    RecAlarm(ans.TNow, ans.Chet, 'Hi');
  end
    else
    ShapeHi.Brush.Color := clLime;

     UpdateZoom;// rgZoomClick(Sender);
  //в файл
//  if ans.Time > dtNewFileName*(iNewFile+1) then //86400 -это сутки. Проверяла на 10 секундах
  if dateOf(ans.TNow) <> dateOf(oldAnsDate) then //Смена даты -> смена имени файла
  begin
    ChartChetImp.Series[0].Clear;
    FormSetup.ChartTempN.Series[0].Clear;
//    FormSetup.ChartADCN.Series[0].Clear;
    FormSetup.ChartTempN.Series[1].Clear;
    FormSetup.ChartTempN.Series[2].Clear;


    //    iNewFile := iNewFile+1;
    if FSData<>nil then
      FreeAndNil(FSData);
    DateTimeToString(Fname, 'dd-mm-yyyy', Now);
    Fname := Dir + maskFile + Fname + '.csv';

    FSData := TFileStream.Create(Fname, fmCreate);
    s := 'Time'+ #9 + 'SekTime(s)' + #9 + #9 +  'Temp' + #9 + 'ADC' + #9 + 'Schet' + #9 + #9 + 'Density (Schet*Koeff+b)'  + #13#10;
    FSData.WriteBuffer(s[1], length(s));
    leFileName.Text := ExtractFileName(Fname);
  end;
  oldAnsDate := ans.TNow;
  DateTimeToString(sTime, 'hh:MM:ss', Now);
//  leTime.Text := sTime;
  leFileName.Text := ExtractFileName(Fname);

  s := TimeToStr(ans.TNow)+ #9 + Format('%.2f', [ans.Time], FS) + #9+ #9  + Format('%.2f', [ans.Temp], FS) + #9 + Format('%.2f', [ans.ADC], FS) + #9 + IntToStr(ans.Chet) + #9 + #9 + Format('%.5f', [Plotn{ans.Chet*Koeff+bKoeff}], FS) +  #13#10;
  FSData.WriteBuffer(s[1], length(s));
end;

procedure TFramePlotnomer.rgZoomClick(Sender: TObject);
begin
  if rgZoom.ItemIndex = 0 then
  begin
    series1.DrawAllPoints := False;

    cbAutoScaleX.Checked := false;
    ChartChetImp.BottomAxis.Automatic := false;
    FormSetup.series1.DrawAllPoints := False;
    FormSetup.series2.DrawAllPoints := False;
    FormSetup.series3.DrawAllPoints := False;
    FormSetup.ChartTempN.BottomAxis.Automatic := false;
//    FormSetup.ChartADCN.BottomAxis.Automatic := false;
  end;
  if rgZoom.ItemIndex = 1 then // последний час
  begin
    cbAutoScaleX.Checked := false;
    ChartChetImp.BottomAxis.Automatic := false;
    series1.DrawAllPoints := True;
    FormSetup.ChartTempN.BottomAxis.Automatic := false;
    FormSetup.series1.DrawAllPoints := True;
//    FormSetup.ChartADCN.BottomAxis.Automatic := false;
    FormSetup.series2.DrawAllPoints := True;
    FormSetup.series3.DrawAllPoints := True;
  end;
{  if rgZoom.ItemIndex = 2 then //последние 10 мин
  begin
    cbAutoScaleX.Checked := false;
    ChartChetImp.BottomAxis.Automatic := false;
    series1.DrawAllPoints := True;
    FormSetup.ChartTempN.BottomAxis.Automatic := false;
    FormSetup.series1.DrawAllPoints := True;
//    FormSetup.ChartADCN.BottomAxis.Automatic := false;
    FormSetup.series2.DrawAllPoints := True;
    FormSetup.series3.DrawAllPoints := True;
  end;
  if rgZoom.ItemIndex = 3 then //последняя 1 мин
  begin
    cbAutoScaleX.Checked := false;
    ChartChetImp.BottomAxis.Automatic := false;
    series1.DrawAllPoints := True;
    FormSetup.ChartTempN.BottomAxis.Automatic := false;
    FormSetup.series1.DrawAllPoints := True;
//    FormSetup.ChartADCN.BottomAxis.Automatic := false;
    FormSetup.series2.DrawAllPoints := True;
    FormSetup.series3.DrawAllPoints := True;
  end;
  }
  UpdateZoom;
end;

procedure TFramePlotnomer.UpdateZoom;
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
    if FormSetup.Visible then
    begin
      FormSetup.ChartTempN.BottomAxis.Automatic := true;
//      FormSetup.ChartADCN.BottomAxis.Automatic := true;
    end;
  end;

  if rgZoom.ItemIndex = 1 then // последний час
  begin
    ChartChetImp.BottomAxis.SetMinMax(IncMinute(XNow, -60), XNow);
    if FormSetup.Visible then
    begin
    FormSetup.ChartTempN.BottomAxis.SetMinMax(IncMinute(XNow, -60), XNow);
//    FormSetup.ChartADCN.BottomAxis.SetMinMax(IncMinute(XNow, -60), XNow);
    end;
  end;
{  if rgZoom.ItemIndex = 2 then //последние 10 мин
  begin
    ChartChetImp.BottomAxis.SetMinMax(IncMinute(XNow, -10), XNow);
    if FormSetup.Visible then
    begin
      FormSetup.ChartTempN.BottomAxis.SetMinMax(IncMinute(XNow, -10), XNow);
//      FormSetup.ChartADCN.BottomAxis.SetMinMax(IncMinute(XNow, -10), XNow);
    end;
  end;
  if rgZoom.ItemIndex = 3 then //последняя 1 мин
  begin
    ChartChetImp.BottomAxis.SetMinMax(IncMinute(XNow, -1), XNow);
    if FormSetup.Visible then
    begin
      FormSetup.ChartTempN.BottomAxis.SetMinMax(IncMinute(XNow, -1), XNow);
//      FormSetup.ChartADCN.BottomAxis.SetMinMax(IncMinute(XNow, -1), XNow);
    end;
  end;
}//if rgZoom.ItemIndex = 4 then //пользователь
  if rgZoom.ItemIndex = 2 then //пользователь
  begin
  //ничего не делать, чтобы не сбить zoom пользователя мышкой
  end;

end;

procedure TFramePlotnomer.SaveIniFr;
var
  Fini: TIniFile;
  FNameIni: string;
  i: integer;
begin
  FNameIni := ChangeFileExt(ParamStr(0), '.ini');
  Fini := TIniFile.Create(FNameIni);
  try
    Fini.WriteString('Frame', 'COMPort', cbPorts.Items[cbPorts.ItemIndex]);
    Fini.WriteInteger('Frame', 'Timeout', TimeOut);
    Fini.WriteString('Frame', 'maskFile', maskFile);
    Fini.WriteString('Frame', 'Fname', Fname);
    Fini.WriteFloat('Frame', 'Ttimer', Ttimer); //период обновления
    Fini.WriteInteger('Frame', 'TimeRun', TimeRun);
//    Fini.WriteBool('Frame', 'ShowMemoRecv', MemoRecv.Visible);
    Fini.WriteInteger('Frame', 'dtNewFileName', dtNewFileName);
    Fini.WriteFloat('Frame', 'Koeff', Koeff);
    Fini.WriteFloat('Frame', 'bKoeff', bKoeff);
    Fini.WriteInteger('Frame', 'Zoom', rgZoom.ItemIndex);
    Fini.WriteString('Frame', 'Pmax', leYmax.Text);
    Fini.WriteString('Frame', 'Pmin', leYmin.Text);
    Fini.WriteString('Frame', 'Refresh', leRepaint.Text);
    Fini.WriteBool('Frame', 'PanVisible', GroupBox4.Visible);

    Fini.WriteInteger('FrameCalib', 'Zoom', CalibrrgZoom);
    Fini.WriteString('FrameCalib', 'Pmax', CalibrYmaxLE);
    Fini.WriteString('FrameCalib', 'Pmin', CalibrYminLE);
    Fini.WriteBool('FrameCalib', 'PanVisible', CalibrPanVisible);
    Fini.WriteString('FrameCalib', 'P1', CalibrPl1);
    Fini.WriteString('FrameCalib', 'P2', CalibrPl2);
    Fini.WriteString('FrameCalib', 'P3', CalibrPl3);
    Fini.WriteString('FrameCalib', 'P4', CalibrPl4);
    Fini.WriteString('FrameCalib', 'P5', CalibrPl5);
    Fini.WriteString('FrameCalib', 't1', CalibrT1);
    Fini.WriteString('FrameCalib', 't2', CalibrT2);
    Fini.WriteString('FrameCalib', 't3', CalibrT3);
    Fini.WriteString('FrameCalib', 't4', CalibrT4);
    Fini.WriteString('FrameCalib', 't5', CalibrT5);
    Fini.WriteString('FrameCalib', 'Schet1', CalibrSchet1);
    Fini.WriteString('FrameCalib', 'Schet2', CalibrSchet2);
    Fini.WriteString('FrameCalib', 'Schet3', CalibrSchet3);
    Fini.WriteString('FrameCalib', 'Schet4', CalibrSchet4);
    Fini.WriteString('FrameCalib', 'Schet5', CalibrSchet5);
    Fini.WriteBool('FrameCalib', 'cbPoint1', CalibrCB1);
    Fini.WriteBool('FrameCalib', 'cbPoint2', CalibrCB2);
    Fini.WriteBool('FrameCalib', 'cbPoint3', CalibrCB3);
    Fini.WriteBool('FrameCalib', 'cbPoint4', CalibrCB4);
    Fini.WriteBool('FrameCalib', 'cbPoint5', CalibrCB5);

    Fini.WriteInteger('FrameCalib', 'kListCount', fListFrame.Count);
    for i := 0 to fListFrame.Count-1 do
    begin
      Fini.WriteFloat('FrameCalibKoeff'+IntToSTr(i), 'Plotn', fListFrame[i].Plotn);
      Fini.WriteFloat('FrameCalibKoeff'+IntToSTr(i), 'Schet', fListFrame[i].Schet);
      Fini.WriteFloat('FrameCalibKoeff'+IntToSTr(i), 'k', fListFrame[i].k);
      Fini.WriteFloat('FrameCalibKoeff'+IntToSTr(i), 'b', fListFrame[i].b);
    end;


//    FCalibr.leP1.Text
  finally
    Fini.Free;
  end;
end;

procedure TFramePlotnomer.LoadIniFr;
var
  Fini: TIniFile;
  FNameIni: string;
  ii, i, LCount: integer;
  pp: TCalibrPoint;
begin
  FNameIni := ChangeFileExt(ParamStr(0), '.ini');

  if FileExists(FNameIni) then
  begin
    Fini := TIniFile.Create(FNameIni);
    try
      iniCOM := Fini.ReadString('Frame', 'COMPort', '');
      cbPorts.ItemIndex := cbPorts.Items.IndexOf(iniCOM);

//      ShowMessage('LoadIniFr1 ' + iniCOM);
      dtNewFileName := Fini.ReadInteger('Frame', 'dtNewFileName', 86400); //сутки по умолчанию
      TimeOut := Fini.ReadInteger('Frame', 'Timeout', 1200);
      maskFile := Fini.ReadString('Frame', 'maskFile', 'data_');
      label8.Caption := maskFile;

      Fname := Fini.ReadString('Frame', 'Fname', Fname);
      if not FileExists(Fname) then
      begin
        DateTimeToString(Fname, 'dd-mm-yyyy', Now);
        Fname := Dir + maskFile + Fname + '.csv';
      end;
      leFileName.Text := ExtractFileName(Fname);


      Ttimer := Fini.ReadFloat('Frame', 'Ttimer', 1.0); //период обновления
      leRePaint.Text := Format('%.2f', [Ttimer], FS);
      TimeRun := Fini.ReadInteger('Frame', 'TimeRun', 100);
      leTimeRun.Text := IntToStr(TimeRun);
 //     MemoRecv.Visible := Fini.ReadBool('Frame', 'ShowMemoRecv', true);
//      cbShowMemo.Checked := MemoRecv.Visible;
//      cbShowMemo.Visible := MemoRecv.Visible;
      leRePaint.Font.Color := clBlack;
      leTimeRun.Font.Color := clBlack;
      btnOkRepaint.Font.Color := clBlack;
       btnOkTimeRun.Font.Color := clBlack;
      Koeff := Fini.ReadFloat('Frame', 'Koeff', 1.00);
      bKoeff := Fini.ReadFloat('Frame', 'bKoeff', 1.00);
      label6.Caption := 'Калибровочный коэффициент k = ' + Format('%.2f', [Koeff]) + Format('; b = %.2f', [bKoeff]);
      IrgZoom := Fini.ReadInteger('Frame', 'Zoom', 2);

      sYmaxLE := Fini.ReadString('Frame', 'Pmax', '10000');
      sYminLE := Fini.ReadString('Frame', 'Pmin', '0');
      sRepaint := Fini.ReadString('Frame', 'Refresh', '1');
      fPanVisible := Fini.ReadBool('Frame', 'PanVisible', true);


      CalibrrgZoom := Fini.ReadInteger('FrameCalib', 'Zoom', 2);
      CalibrYmaxLE := Fini.ReadString('FrameCalib', 'Pmax', '10000');
      CalibrYminLE := Fini.ReadString('FrameCalib', 'Pmin', '0');
      CalibrPanVisible := Fini.ReadBool('FrameCalib', 'PanVisible', true);
      CalibrPl1 := Fini.ReadString('FrameCalib', 'P1', '1000');
      CalibrPl2 := Fini.ReadString('FrameCalib', 'P2', '2000');
      CalibrPl3 := Fini.ReadString('FrameCalib', 'P3', '3000');
      CalibrPl4 := Fini.ReadString('FrameCalib', 'P4', '4000');
      CalibrPl5 := Fini.ReadString('FrameCalib', 'P5', '5000');
      CalibrT1 := Fini.ReadString('FrameCalib', 't1', '100');
      CalibrT2 := Fini.ReadString('FrameCalib', 't2', '100');
      CalibrT3 := Fini.ReadString('FrameCalib', 't3', '100');
      CalibrT4 := Fini.ReadString('FrameCalib', 't4', '100');
      CalibrT5 := Fini.ReadString('FrameCalib', 't5', '100');

      CalibrSchet1 := Fini.ReadString('FrameCalib', 'Schet1', '2000');
      CalibrSchet2 := Fini.ReadString('FrameCalib', 'Schet2', '4000');
      CalibrSchet3 := Fini.ReadString('FrameCalib', 'Schet3', '6000');
      CalibrSchet4 := Fini.ReadString('FrameCalib', 'Schet4', '8000');
      CalibrSchet5 := Fini.ReadString('FrameCalib', 'Schet5', '9000');

      CalibrCB1 := Fini.ReadBool('FrameCalib', 'cbPoint1', true);
      CalibrCB2 := Fini.ReadBool('FrameCalib', 'cbPoint2', true);
      CalibrCB3 := Fini.ReadBool('FrameCalib', 'cbPoint3', true);
      CalibrCB4 := Fini.ReadBool('FrameCalib', 'cbPoint4', true);
      CalibrCB5 := Fini.ReadBool('FrameCalib', 'cbPoint5', true);

//            ShowMessage('LoadIniFr22 ');
    fListFrame.Clear;
    LCount := Fini.ReadInteger('FrameCalib', 'kListCount', 0);
    for i := 0 to LCount-1 do
    begin
      pp.Plotn := Fini.ReadFloat('FrameCalibKoeff'+IntToSTr(i), 'Plotn', 1000);
      pp.Schet := Fini.ReadFloat('FrameCalibKoeff'+IntToSTr(i), 'Schet', 1000);
      pp.k := Fini.ReadFloat('FrameCalibKoeff'+IntToSTr(i), 'k', 1);
      pp.b := Fini.ReadFloat('FrameCalibKoeff'+IntToSTr(i), 'b', 1);
      fListFrame.Add(pp);
    end;

    finally
      Fini.Free;
    end;
  end;
end;


procedure TFramePlotnomer.ShowHideMemo1Click(Sender: TObject);
begin
{  if MemoRecv.Visible then
  begin
    MemoRecv.Visible := false;
    cbShowMemo.Checked := false;
    cbShowMemo.Visible := false;
  end
  else
  begin
    MemoRecv.Visible := true;
    cbShowMemo.Checked := true;
    cbShowMemo.Visible := true;
  end;  }
end;

procedure TFramePlotnomer.StopRun(Sender: TObject);
begin
  Button1.Enabled := true;
  ShapeRun.Brush.Color := clRed;
  btnStart.Enabled := true;
  btnStop.Enabled := true;
  if FSData<>nil then
    FreeAndNil(FSData);
  if FSLimits<>nil then
    FreeAndNil(FSLimits);

  cbContinios.Enabled := true;

  EnDis;
end;

procedure TFramePlotnomer.TimerNowTimer(Sender: TObject);
var
  s: string;
begin
  DateTimeToString(s, 'h:MM:ss', Now);
  leTime.Text := s;
end;

procedure TFramePlotnomer.TimerStartTimer(Sender: TObject);
begin
  TimerStart.Enabled := false;
  rgZoom.ItemIndex := IrgZoom;
  leYmax.Text := sYmaxLE;
  leYmin.Text := sYminLE;
  leRepaint.Text := sRepaint;
  GroupBox4.Visible := fPanVisible;
  if GroupBox4.Visible then
  begin
    btnPanVisible.Caption := '->';
  end
  else
  begin
    btnPanVisible.Caption := '<-';
  end;

  if cbPorts.ItemIndex = -1 then
  begin
    ShowMessage('Не найден порт ' + iniCOM);
  end
  else
  begin
 //   cbPorts.Text := iniCOM;
//    ShowMessage('Порт ' + cbPorts.Items[cbPorts.ItemIndex]);
    btnConnect.Click;
    if FPort.Active then
      btnStart.Click
    else
      ShowMessage('не удалось подключиться к ' + iniCOM);
  end;

end;

procedure TFramePlotnomer.WMPowerBroadcast(var Msg: TMessage);
begin
inherited;
  if Msg.Wparam = PBT_APMQUERYSUSPEND then
    Msg.Result := BROADCAST_QUERY_DENY;

end;

end.
