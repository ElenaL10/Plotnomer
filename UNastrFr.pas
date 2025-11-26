unit UNastrFr;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMustComPort, Vcl.ActnList,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, IniFiles, Vcl.ComCtrls, UFS,
  VCLTee.TeEngine, VCLTee.TeeProcs, VCLTee.Chart, UTeeChartEx, VCLTee.Series,
  Vcl.Menus,UMinimazedChildForms;

type
  TFormSetup = class(TForm)
    StatusBar1: TStatusBar;
    pmChartTemp: TPopupMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    lePorog: TLabeledEdit;
    leGain: TLabeledEdit;
    leUSiPM: TLabeledEdit;
    btnSetPorog: TBitBtn;
    btnSetGain: TBitBtn;
    btnSetUSiPM: TBitBtn;
    btnGetPorog: TButton;
    btnGetGain: TButton;
    btnGetUSiPM: TButton;
    MemoRecv: TMemo;
    cbShowMemo: TCheckBox;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Panel1: TPanel;
    btnChoseU33: TButton;
    btnSetAll: TBitBtn;
    btnGetAll: TBitBtn;
    GroupBox3: TGroupBox;
    leTChetImp: TLabeledEdit;
    leTTemp: TLabeledEdit;
    btnSetTChetImp: TButton;
    btnGetTChetImp: TButton;
    btnSetTTemp: TButton;
    btnGetTTemp: TButton;
    GroupBox4: TGroupBox;
    leSrADC: TLabeledEdit;
    leSrTemp: TLabeledEdit;
    leSrChetImp: TLabeledEdit;
    btnSetSrADC: TBitBtn;
    btnGetSrADC: TBitBtn;
    btnSetSrTemp: TBitBtn;
    btnGetSrTemp: TBitBtn;
    btnSetSrChetImp: TBitBtn;
    btnGetSrChetImp: TBitBtn;
    GroupBox5: TGroupBox;
    leKTermo: TLabeledEdit;
    leUSmeTermo: TLabeledEdit;
    btnSetKTermo: TBitBtn;
    btnSetUSmeTermo: TBitBtn;
    btnGetKTermo: TBitBtn;
    btnGetUSmeTermo: TBitBtn;
    PanelLabel: TPanel;
    Gb_Limist: TGroupBox;
    leHiLimit: TLabeledEdit;
    leLowLimit: TLabeledEdit;
    btnSetLimit: TBitBtn;
    ActionList1: TActionList;
    aSetGain: TAction;
    aSetUonSiPM: TAction;
    aGetGain: TAction;
    aGetUonSiPM: TAction;
    aSetTChetImp: TAction;
    aSetTTemp: TAction;
    aGetTTemp: TAction;
    aGetTChetImp: TAction;
    aSetSrADC: TAction;
    aSetSrTemp: TAction;
    aSetSrChetImp: TAction;
    aGetSrADC: TAction;
    aGetSrTemp: TAction;
    aGetSrChetImp: TAction;
    aGetU33: TAction;
    aSetPorog: TAction;
    aGetPorog: TAction;
    aSetUSmeTermo: TAction;
    aGetUSmeTermo: TAction;
    aSetKTermo: TAction;
    aGetKTermo: TAction;
    Timer1: TTimer;
    PopupMenu1: TPopupMenu;
    ShowHidememo1: TMenuItem;
    Panel3: TPanel;
    Panel4: TPanel;
    ChartTempN: TChartEx;
    Series1: TFastLineSeries;
    Series2: TFastLineSeries;
    Series3: TFastLineSeries;
    cbTempOn: TCheckBox;
    cbADCon: TCheckBox;
    cbSchetOn: TCheckBox;
    Label4: TLabel;
    leYmax: TLabeledEdit;
    leYmin: TLabeledEdit;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    cbYAutosc: TCheckBox;
    edTemp: TEdit;
    edADC: TEdit;
    edCh: TEdit;
    ColorBoxTemp: TColorBox;
    ColorBoxADC: TColorBox;
    ColorBoxSchet: TColorBox;
    leADCMax: TLabeledEdit;
    BitBtn1: TBitBtn;
    BitBtn4: TBitBtn;
    leADCmin: TLabeledEdit;
    cbYAutosc1: TCheckBox;
    Label5: TLabel;
    Label6: TLabel;
    edPosAxisTemp: TEdit;
    edPosAxisADC: TEdit;
    Button1: TButton;
    Edit1: TEdit;
    Label7: TLabel;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    BitBtn7: TBitBtn;
    procedure aSetGainExecute(Sender: TObject);
    procedure leGainEnter(Sender: TObject);
    procedure leGainExit(Sender: TObject);
    procedure leGainChange(Sender: TObject);
    procedure btnSetGainClick(Sender: TObject);
    procedure aSetUonSiPMExecute(Sender: TObject);
    procedure btnSetUSiPMClick(Sender: TObject);
    procedure leUSiPMChange(Sender: TObject);
    procedure leUSiPMEnter(Sender: TObject);
    procedure leUSiPMExit(Sender: TObject);
    procedure aGetGainExecute(Sender: TObject);
    procedure btnGetGainClick(Sender: TObject);
    procedure aGetUonSiPMExecute(Sender: TObject);
    procedure btnGetUSiPMClick(Sender: TObject);
    procedure btnChoseU33Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnSetTChetImpClick(Sender: TObject);
    procedure aSetTChetImpExecute(Sender: TObject);
    procedure btnSetTTempClick(Sender: TObject);
    procedure aSetTTempExecute(Sender: TObject);
    procedure leTChetImpChange(Sender: TObject);
    procedure leTChetImpEnter(Sender: TObject);
    procedure leTChetImpExit(Sender: TObject);
    procedure leTTempChange(Sender: TObject);
    procedure leTTempEnter(Sender: TObject);
    procedure leTTempExit(Sender: TObject);
    procedure aGetTChetImpExecute(Sender: TObject);
    procedure btnGetTChetImpClick(Sender: TObject);
    procedure aGetTTempExecute(Sender: TObject);
    procedure btnGetTTempClick(Sender: TObject);
    procedure btnSetSrADCClick(Sender: TObject);
    procedure btnSetSrTempClick(Sender: TObject);
    procedure btnSetSrChetImpClick(Sender: TObject);
    procedure aSetSrADCExecute(Sender: TObject);
    procedure aSetSrTempExecute(Sender: TObject);
    procedure aSetSrChetImpExecute(Sender: TObject);
    procedure leSrADCChange(Sender: TObject);
    procedure leSrADCEnter(Sender: TObject);
    procedure leSrADCExit(Sender: TObject);
    procedure leSrTempChange(Sender: TObject);
    procedure leSrTempEnter(Sender: TObject);
    procedure leSrTempExit(Sender: TObject);
    procedure leSrChetImpChange(Sender: TObject);
    procedure leSrChetImpEnter(Sender: TObject);
    procedure leSrChetImpExit(Sender: TObject);
    procedure aGetSrADCExecute(Sender: TObject);
    procedure aGetSrTempExecute(Sender: TObject);
    procedure aGetSrChetImpExecute(Sender: TObject);
    procedure btnGetSrADCClick(Sender: TObject);
    procedure btnGetSrTempClick(Sender: TObject);
    procedure btnGetSrChetImpClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnSetAllClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnGetAllClick(Sender: TObject);
    procedure aGetU33Execute(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure btnSetPorogClick(Sender: TObject);
    procedure aSetPorogExecute(Sender: TObject);
    procedure aGetPorogExecute(Sender: TObject);
    procedure btnGetPorogClick(Sender: TObject);
    procedure btnSetUSmeTermoClick(Sender: TObject);
    procedure btnGetUSmeTermoClick(Sender: TObject);
    procedure aSetUSmeTermoExecute(Sender: TObject);
    procedure aSetKTermoExecute(Sender: TObject);
    procedure leUSmeTermoChange(Sender: TObject);
    procedure leUSmeTermoEnter(Sender: TObject);
    procedure leUSmeTermoExit(Sender: TObject);
    procedure leKTermoChange(Sender: TObject);
    procedure leKTermoEnter(Sender: TObject);
    procedure leKTermoExit(Sender: TObject);
    procedure btnSetKTermoClick(Sender: TObject);
    procedure btnGetKTermoClick(Sender: TObject);
    procedure aGetKTermoExecute(Sender: TObject);
    procedure aGetUSmeTermoExecute(Sender: TObject);
    procedure lePorogChange(Sender: TObject);
    procedure lePorogEnter(Sender: TObject);
    procedure lePorogExit(Sender: TObject);
    procedure leHiLimitChange(Sender: TObject);
    procedure leLowLimitChange(Sender: TObject);
    procedure leHiLimitEnter(Sender: TObject);
    procedure leHiLimitExit(Sender: TObject);
    procedure leLowLimitEnter(Sender: TObject);
    procedure leLowLimitExit(Sender: TObject);
    procedure btnSetLimitClick(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure ShowHidememo1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure cbSchetOnClick(Sender: TObject);
    procedure cbADConClick(Sender: TObject);
    procedure cbTempOnClick(Sender: TObject);
    procedure leYmaxEnter(Sender: TObject);
    procedure leYmaxExit(Sender: TObject);
    procedure leYminEnter(Sender: TObject);
    procedure leYminExit(Sender: TObject);
    procedure cbYAutoscClick(Sender: TObject);
    procedure ColorBoxTempChange(Sender: TObject);
    procedure ColorBoxADCChange(Sender: TObject);
    procedure ColorBoxSchetChange(Sender: TObject);
    procedure leADCMaxEnter(Sender: TObject);
    procedure leADCMaxExit(Sender: TObject);
    procedure leADCminEnter(Sender: TObject);
    procedure leADCminExit(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure cbYAutosc1Click(Sender: TObject);
    procedure edPosAxisTempChange(Sender: TObject);
    procedure edPosAxisADCChange(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);
  private
    FPort: TMustComPort;
    TimeOut: integer;
    procedure SetPort(const Value: TMustComPort);

    function SetUint32(par, Ch: byte; val: cardinal): boolean;
    function GetUint32(par, Ch: byte; var rez: cardinal): boolean;
    function SetFloat(par, Ch: byte; valF: single): boolean;
    function GetFloat(par, Ch: byte; var rez:single): boolean;
    procedure DoRecvU33;

    procedure SaveIni;
    procedure LoadIni;

  public
    PopravkaPl: double;
    Porog: single; //0..3,3  //Par 0x44, Ch 1
    Gain, UonSiPM: cardinal; //0..255 //Par 0x44, Ch 3//Par 0x44, Ch 4
    U33: Boolean; //Par 0x42 -запись1=On 3,3 V, запись 0 = 0V (Off 3,3V)
    TChetImp: cardinal; //Par 0x47
    TTemp: cardinal; //Par 0x45
    LowLimit, HiLimit: integer;
//    LAxisTemp, LAxisADC: TChartAxis;

    KTermo, USmeTermo: single; //Par 0x4B //Par 0x4C

    srADC, srTemp, srChetImp: cardinal; //Par 0x30 //Par 0x31 //Par 0x32    //0..10

    property Port: TMustComPort read FPort write SetPort;
  end;


implementation

uses UApvByteArrayUtils, UFr;
{$R *.dfm}


//Port

procedure TFormSetup.aGetGainExecute(Sender: TObject);
begin
  if GetUint32($44, $03, Gain) then
  begin
    leGain.Text := IntToStr(Gain);
    leGain.Font.Color := clBlack;
  end
  else
    leGain.Text := '';
end;

procedure TFormSetup.aGetKTermoExecute(Sender: TObject);
begin
  if GetFloat($4B, $00, KTermo) then
  begin
    leKTermo.Text := Format('%.1f', [KTermo], FS);
    leKTermo.Font.Color := clBlack;
  end
  else
    leKTermo.Text := '';
end;

procedure TFormSetup.aGetPorogExecute(Sender: TObject);
begin
  if GetFloat($44, $01, Porog) then
  begin
    lePorog.Text := Format('%.2f', [Porog], FS);
    lePorog.Font.Color := clBlack;
  end
  else
    lePorog.Text := '';
end;

procedure TFormSetup.aGetSrADCExecute(Sender: TObject);
begin
  if GetUint32($30, $00, SrADC) then
  begin
    leSrADC.Text := IntToStr(SrADC);
    leSrADC.Font.Color := clBlack;
  end
  else
    leSrADC.Text := '';

end;

procedure TFormSetup.aGetSrChetImpExecute(Sender: TObject);
begin
  if GetUint32($32, $00, SrChetImp) then
  begin
    leSrChetImp.Text := IntToStr(SrChetImp);
    leSrChetImp.Font.Color := clBlack;
  end
  else
    leSrChetImp.Text := '';

end;

procedure TFormSetup.aGetSrTempExecute(Sender: TObject);
begin
  if GetUint32($31, $00,SrTemp) then
  begin
    leSrTEmp.Text := IntToStr(SrTemp);
    leSrTemp.Font.Color := clBlack;
  end
  else
    leSrTEmp.Text := '';
end;

procedure TFormSetup.aGetTChetImpExecute(Sender: TObject);
begin
  if GetUint32($47, $00, TChetImp) then
  begin
    leTChetImp.Text := IntToStr(TChetImp);
    leTChetImp.Font.Color := clBlack;
  end
  else
  leTChetImp.Text := '';
end;

procedure TFormSetup.aGetTTempExecute(Sender: TObject);
begin
  if GetUint32($45, $00, TTemp) then
  begin
    leTTemp.Text := IntToStr(TTemp);
    leTTemp.Font.Color := clBlack;
  end
  else
    leTTemp.Text := '';
end;

procedure TFormSetup.aGetU33Execute(Sender: TObject);
var
  s, s1: RawByteString;
  sz: integer;
begin
  s1 := #$23#$42#$00#$52#$00#$00#$00#$00#$2A;
  Port.Lock;
  try
    Port.SendData(@s1[1], Length(s1));
    if cbShowMemo.Checked then
      begin
        MemoRecv.Lines.Add('отправлено: [ ' + ByteArrayAsString(@(s1[1]), Length(s1))  +  ' ]');
      end;

    sz := 9;
    SetLength(s, sz);
    if Fport.RecieveDataWait(@(s[1]), sz, TimeOut) = icp_ok then
    begin
      if cbShowMemo.Checked then
        begin
          MemoRecv.Lines.Add('получено [ ' + ByteArrayAsString(@(s[1]), sz)  +  ' ]');
        end;
      if (s[1]=ansichar($01)) and (s[2]=ansichar($FF)) and (s[3]=ansichar($FF)) and (s[8]=#13) and (s[9]=#10) then
      begin
  //         Result := true;
          if s[7] = Ansichar($01) then
          begin
            btnChoseU33.Caption := '--->';
            U33 := true;
            Panel1.Caption := '3.3 V';
          end
          else
          begin
            btnChoseU33.Caption := '<---';
            U33 := false;
            Panel1.Caption := '0 V';
          end;
        end;
    end
    else
     begin
      if cbShowMemo.Checked then
        MemoRecv.Lines.Add('Нет ответа');
  //    Result := false;
    end;
  finally
    Port.Unlock;
  end;

end;

procedure TFormSetup.aGetUonSiPMExecute(Sender: TObject);
begin
  if GetUint32($44, $04, UonSiPM) then
  begin
    leUSiPM.Text := IntToStr(UonSiPM);
    leUSiPM.Font.Color := clBlack;
  end
  else
    leUSiPM.Text := '';

end;

procedure TFormSetup.aGetUSmeTermoExecute(Sender: TObject);
begin
  if GetFloat($4C, $00, USmeTermo) then
  begin
    leUSmeTermo.Text := Format('%.1f', [USmeTermo], FS);
    leUSmeTermo.Font.Color := clBlack;
  end
  else
    leUSmeTermo.Text := '';
end;

procedure TFormSetup.aSetGainExecute(Sender: TObject);
begin
  try
    Gain := Cardinal(StrToInt(leGain.Text));
  except
    on e: exception do
      raise Exception.Create('Gain must be integer: ' + e.message);
  end;
  if (Gain>255) or (Gain<0) then
    raise Exception.Create('Gain must be 0..255');

  if SetUint32($44, $03, Gain) then
    leGain.Font.Color := clBlack;

end;

procedure TFormSetup.aSetKTermoExecute(Sender: TObject);
var
  val: single;
begin
  try
    val := StrToFloat(leKTermo.Text, FS);
  except
    on e: exception do
      raise Exception.Create('Koeff termo must be float (Desimal Separator = ","): ' + e.message);
  end;
  if SetFloat($4B,$00, val) then
    leKTermo.Font.Color := clBlack;
end;

procedure TFormSetup.aSetPorogExecute(Sender: TObject);
var
  val: single;
begin
  try
    val := StrToFloat(lePorog.Text, FS);
    Porog := val;
  except
    on e: exception do
      raise Exception.Create('Porog must be float (Desimal Separator = ","): ' + e.message);
  end;
  if SetFloat($44,$01, val) then
    lePorog.Font.Color := clBlack;
end;

procedure TFormSetup.aSetSrADCExecute(Sender: TObject);
begin
  try
    srADC := Cardinal(StrToInt(leSrADC.Text));
  except
    on e: exception do
      raise Exception.Create('Count must be integer: ' + e.message);
  end;
  if (srADC>10) or (srADC<0) then
    raise Exception.Create('Count must be 0..10');

  if SetUint32($30, $00, srADC) then
    lesrADC.Font.Color := clBlack;

end;

procedure TFormSetup.aSetSrChetImpExecute(Sender: TObject);
begin
  try
    srChetImp := Cardinal(StrToInt(leSrChetImp.Text));
  except
    on e: exception do
      raise Exception.Create('Count must be integer: ' + e.message);
  end;
  if (srChetImp>10) or (srChetImp<0) then
    raise Exception.Create('Count must be 0..10');

  if SetUint32($32, $00, srChetImp) then
    lesrChetImp.Font.Color := clBlack;

end;

procedure TFormSetup.aSetSrTempExecute(Sender: TObject);
begin
  try
    srTemp := Cardinal(StrToInt(leSrTemp.Text));
  except
    on e: exception do
      raise Exception.Create('Count must be integer: ' + e.message);
  end;
  if (srTemp>10) or (srTemp<0) then
    raise Exception.Create('Count must be 0..10');

  if SetUint32($31, $00, srTemp) then
    leSrTemp.Font.Color := clBlack;

end;

procedure TFormSetup.aSetTChetImpExecute(Sender: TObject);
begin
  try
    TChetImp := Cardinal(StrToInt(leTChetImp.Text));
  except
    on e: exception do
      raise Exception.Create('Perion izmereniya cheta impulsov must be integer: ' + e.message);
  end;
  if SetUint32($47, $00, TChetImp) then
    leTChetImp.Font.Color := clBlack;
end;

procedure TFormSetup.aSetTTempExecute(Sender: TObject);
begin
  try
    TTemp := Cardinal(StrToInt(leTTemp.Text));
  except
    on e: exception do
      raise Exception.Create('Perion izmereniya temperature must be integer: ' + e.message);
  end;
  if SetUint32($45, $00, TTemp) then
    leTTemp.Font.Color := clBlack;

end;

procedure TFormSetup.aSetUonSiPMExecute(Sender: TObject);
begin
  try
    UonSiPM := Cardinal(StrToInt(leUSiPM.Text));
  except
    on e: exception do
      raise Exception.Create('U on SiPM must be integer: ' + e.message);
  end;
  if (UonSiPM>255) or (UonSiPM<0) then
    raise Exception.Create('U on SiPM must be 0..255');

  if SetUint32($44, $04, UonSiPM) then
    leUSiPM.Font.Color := clBlack;
end;

procedure TFormSetup.aSetUSmeTermoExecute(Sender: TObject);
var
  val: single;
begin
  try
    val := StrToFloat(leUSmeTermo.Text, FS);
  except
    on e: exception do
      raise Exception.Create('U Sme Termo must be float (Desimal Separator = ","): ' + e.message);
  end;
  if SetFloat($4C,$00, val) then
    leUSmeTermo.Font.Color := clBlack;
end;

procedure TFormSetup.BitBtn1Click(Sender: TObject);
var
  iTemp: integer;
begin
  if cbYAutoSc1.Checked then
  begin
    cbYAutoSc1.Checked := false;
    ChartTempN.LeftAxis.Automatic := false;
//    LaxisADC.Automatic := false;
  end;

  if not TryStrToInt(leADCmax.Text, iTemp) then
  begin
    leADCmax.Font.Color := clRed;
    Exit;
  end;
  leADCmax.Font.Color := clBlack;
  ChartTempN.LeftAxis.Maximum := iTemp;
//  LaxisADC.Maximum := iTemp;
end;

procedure TFormSetup.BitBtn2Click(Sender: TObject);
var
  iTemp: integer;
begin
  if cbYAutoSc.Checked then
  begin
    cbYAutoSc.Checked := false;
//  ChartTempN.LeftAxis.Automatic := false;
  ChartTempN.RightAxis.Automatic := false;
  end;

  if not TryStrToInt(leYmax.Text, iTemp) then
  begin
    leYmax.Font.Color := clRed;
    Exit;
  end;
  leYmax.Font.Color := clBlack;
//  ChartTempN.LeftAxis.Maximum := iTemp;
  ChartTempN.RightAxis.Maximum := iTemp;
end;

procedure TFormSetup.BitBtn3Click(Sender: TObject);
var
  iTemp: integer;
begin
//  ChartTempN.LeftAxis.Automatic := false;
  ChartTempN.RightAxis.Automatic := false;
  if not TryStrToInt(leYmin.Text, iTemp) then
  begin
    leYmin.Font.Color := clRed;
    Exit;
  end;
  leYmin.Font.Color := clBlack;
//  ChartTempN.LeftAxis.Minimum := iTemp;
  ChartTempN.RightAxis.Minimum := iTemp;
end;

procedure TFormSetup.BitBtn4Click(Sender: TObject);
var
  iTemp: integer;
begin
  ChartTempN.LeftAxis.Automatic := false;
//  ChartTempN.RightAxis.Automatic := false;
  if not TryStrToInt(leADCmin.Text, iTemp) then
  begin
    leADCmin.Font.Color := clRed;
    Exit;
  end;
  leADCmin.Font.Color := clBlack;
  ChartTempN.LeftAxis.Minimum := iTemp;
//  ChartTempN.RightAxis.Minimum := iTemp;
end;

procedure TFormSetup.BitBtn5Click(Sender: TObject);
begin
  if TryStrToFloat(Edit1.Text, PopravkaPl, FS) then
  begin
    BitBtn5.Font.Color := clWindowText;
  end
  else
  begin
    ShowMessage('Значение в поле должно быть числом! Разделитель целой и дробной части - запятая');
  end;

end;

procedure TFormSetup.BitBtn6Click(Sender: TObject);
begin
    LoadIni;
  //    StatusBar1.SimpleText := '';
    Application.ProcessMessages;
    Sleep(1);
    U33 := not U33; //чтобы верно установилось по кнопке:
    btnSetAll.Click;

end;

procedure TFormSetup.BitBtn7Click(Sender: TObject);
begin
  SaveIni;
end;

procedure TFormSetup.btnGetAllClick(Sender: TObject);
begin
  StatusBar1.SimpleText := '';
  aGetPorogExecute(sender);
  aGetGainExecute(sender);
  aGetUonSiPMExecute(sender);
  aGetTTempExecute(sender);

  aGetU33Execute(sender);

  aGetTChetImpExecute(sender);
  aGetSrADCExecute(sender);
  aGetSrTempExecute(sender);
  aGetSrChetImpExecute(sender);
  aGetKTermoExecute(sender);
  aGetUSmeTermoExecute(sender);

  StatusBar1.SimpleText := 'Параметры считаны из прибора';
end;

procedure TFormSetup.btnGetGainClick(Sender: TObject);
begin
  aGetGainExecute(sender);
  leGain.Font.Color := clBlack;
end;

procedure TFormSetup.btnGetKTermoClick(Sender: TObject);
begin
  aGetKTermoExecute(sender);
end;

procedure TFormSetup.btnGetPorogClick(Sender: TObject);
begin
  aGetPorogExecute(sender);
end;

procedure TFormSetup.btnGetSrADCClick(Sender: TObject);
begin
  aGetSrADCExecute(sender);
end;

procedure TFormSetup.btnGetSrChetImpClick(Sender: TObject);
begin
  aGetSrChetImpExecute(sender);
end;

procedure TFormSetup.btnGetSrTempClick(Sender: TObject);
begin
  aGetSrTempExecute(sender);
end;

procedure TFormSetup.btnGetTChetImpClick(Sender: TObject);
begin
  aGetTChetImpExecute(sender);
end;

procedure TFormSetup.btnGetUSiPMClick(Sender: TObject);
begin
  aGetUonSiPMExecute(sender);
end;

procedure TFormSetup.btnGetUSmeTermoClick(Sender: TObject);
begin
  aGetUSmeTermoExecute(sender);
end;

procedure TFormSetup.btnSetAllClick(Sender: TObject);
begin
  PanelLabel.Visible := true;
  StatusBar1.SimpleText := 'Установка параметров в прибор...';
  Application.ProcessMessages;
  Sleep(1);
  try
    screen.Cursor := crHourGlass;
    aSetPorogExecute(Sender);
    aSetGainExecute(sender);
    aSetUonSiPMExecute(sender);
    aSetTChetImpExecute(sender);
    btnChoseU33.Click;
    aSetTTempExecute(sender);
    aSetSrADCExecute(sender);
    aSetSrTempExecute(sender);
    aSetSrChetImpExecute(sender);
    aSetKTermoExecute(sender);
    aSetUSmeTermoExecute(sender);
    StatusBar1.SimpleText := 'Параметры установленны в прибор';
    PanelLabel.Visible := false;
  finally
    screen.Cursor := crDefault;
  end;
end;

procedure TFormSetup.btnSetGainClick(Sender: TObject);
begin
  aSetGainExecute(sender);
end;

procedure TFormSetup.btnSetKTermoClick(Sender: TObject);
begin
  aSetKTermoExecute(sender);
end;

procedure TFormSetup.btnSetLimitClick(Sender: TObject);
begin
  if (not TryStrToInt(leHiLimit.Text, HiLimit)) or (not TryStrToInt(leLowLimit.Text, LowLimit)) then
  begin
    ShowMessage('Пределы должны быть целыми числами!');
    Exit;
  end;
  leHiLimit.Font.Color := clBlack;
  leLowLimit.Font.Color := clBlack;
end;

procedure TFormSetup.btnSetPorogClick(Sender: TObject);
begin
  aSetPorogExecute(Sender);
end;

procedure TFormSetup.btnSetSrADCClick(Sender: TObject);
begin
  aSetSrADCExecute(sender);
end;

procedure TFormSetup.btnSetSrTempClick(Sender: TObject);
begin
  aSetSrTempExecute(sender);
end;

procedure TFormSetup.btnSetTChetImpClick(Sender: TObject);
begin
  aSetTChetImpExecute(sender);
end;

procedure TFormSetup.btnSetTTempClick(Sender: TObject);
begin
  aSetTTempExecute(sender);
end;

procedure TFormSetup.btnSetUSiPMClick(Sender: TObject);
begin
 aSetUonSiPMExecute(sender);
end;

procedure TFormSetup.btnSetUSmeTermoClick(Sender: TObject);
begin
  aSetUSmeTermoExecute(sender);
end;

procedure TFormSetup.Button1Click(Sender: TObject);
begin
  ChartTempN.LeftAxis.Visible := true;
end;

procedure TFormSetup.cbADConClick(Sender: TObject);
begin
  if cbADCOn.Checked then
  begin
    Series2.Visible := true;
//    LaxisADC.Visible := true;
    ChartTempN.LeftAxis.Grid.Color := Series2.Color;
    ChartTempN.LeftAxis.LabelsFont.Color := Series2.Color;
    if cbYAutosc1.Checked then
    begin
//      LAxisADC.Automatic := false; //НЕПРАВИЛЬНО РАБОТАЕ true - Захватывает левую ось
//      LAxisADC.SetMinMax(Series2.YValues.MinValue - 10, Series2.YValues.MaxValue + 10); //НЕПРАВИЛЬНО РАБОТАЕ true - Захватывает левую ось
    end;
  end
  else
  begin
    Series2.Visible := false;
    ChartTempN.LeftAxis.Grid.Color := Series1.Color;
    ChartTempN.LeftAxis.LabelsFont.Color := Series1.Color;

//    LaxisADC.Visible := false;
  end;

end;

procedure TFormSetup.cbSchetOnClick(Sender: TObject);
begin
  if cbSchetOn.Checked then
  begin
    Series3.Visible := true;
    cbYAutosc.Checked := true;
  end
  else
    Series3.Visible := false;
end;

procedure TFormSetup.cbTempOnClick(Sender: TObject);
begin
  if cbTempOn.Checked then
  begin
    Series1.Visible := true;
    ChartTempN.LeftAxis.Grid.Color := Series1.Color;
    ChartTempN.LeftAxis.LabelsFont.Color := Series1.Color;

    //LaxisTemp.Visible := true;
    if cbYAutosc1.Checked then
    begin
      //LAxisTemp.Automatic := false; //НЕПРАВИЛЬНО РАБОТАЕ true - Захватывает левую ось
      //LAxisTemp.SetMinMax(Series1.YValues.MinValue - 10, Series1.YValues.MaxValue + 10); //НЕПРАВИЛЬНО РАБОТАЕ true - Захватывает левую ось
    end;

  end
  else
  begin
    Series1.Visible := false;
    ChartTempN.LeftAxis.Grid.Color := Series2.Color;
    ChartTempN.LeftAxis.LabelsFont.Color := Series2.Color;

//    LaxisTemp.Visible := false;
  end;
end;

procedure TFormSetup.cbYAutosc1Click(Sender: TObject);
begin
  if cbYAutosc1.Checked then
  begin
     ChartTempN.LeftAxis.Automatic := true;
//     ChartTempN.RightAxis.Automatic := true;
 //   LAxisTemp.Automatic := false; //НЕПРАВИЛЬНО РАБОТАЕ true - Захватывает левую ось
   // LAxisADC.Automatic := false;
    //а вот так верно:
//    LAxisTemp.SetMinMax(Series1.YValues.MinValue - 10, Series1.YValues.MaxValue + 10);
//    LAxisADC.SetMinMax(Series2.YValues.MinValue - 10, Series2.YValues.MaxValue + 10);

  end
  else
  begin
     ChartTempN.LeftAxis.Automatic := false;
//     ChartTempN.RightAxis.Automatic := false;
//    LAxisTemp.Automatic := false; //НЕПРАВИЛЬНО РАБОТАЕ true - Захватывает левую ось
 //   LAxisADC.Automatic := false;
  end;

end;

procedure TFormSetup.cbYAutoscClick(Sender: TObject);
begin
  if cbYAutosc.Checked then
  begin
     ChartTempN.LeftAxis.Automatic := true;
     ChartTempN.RightAxis.Automatic := true;
  end
  else
  begin
     ChartTempN.LeftAxis.Automatic := false;
     ChartTempN.RightAxis.Automatic := false;
  end;

end;

procedure TFormSetup.ColorBoxADCChange(Sender: TObject);
begin
  Series2.Color := ColorBoxADC.Selected;
  ChartTempN.LeftAxis.LabelsFont.Color := ColorBoxADC.Selected;
  ChartTempN.LeftAxis.Grid.Color := Series2.Color;
//  LaxisADC.LabelsFont.Color := Series2.Color;
//  LaxisADC.Grid.Color := Series2.Color;
//  LaxisADC.Axis.Color := Series2.Color;

end;

procedure TFormSetup.ColorBoxSchetChange(Sender: TObject);
begin
  Series3.Color := ColorBoxSchet.Selected;
  ChartTempN.RightAxis.LabelsFont.Color := ColorBoxSchet.Selected;
//  ChartTempN.LeftAxis.LabelsFont.Color := ColorBoxADC.Selected;
//  ChartTempN.LeftAxis.Grid.Color :=  ColorBoxADC.Selected;
end;

procedure TFormSetup.ColorBoxTempChange(Sender: TObject);
begin
  Series1.Color := ColorBoxTemp.Selected;
  ChartTempN.LeftAxis.LabelsFont.Color := ColorBoxTemp.Selected;
  ChartTempN.LeftAxis.Grid.Color := Series1.Color;
//  LaxisTemp.LabelsFont.Color := Series1.Color;
//  LaxisTemp.Grid.Color := Series1.Color;
//  LaxisTemp.Axis.Color := Series1.Color;
end;

procedure TFormSetup.DoRecvU33;
begin

end;

procedure TFormSetup.Edit1Change(Sender: TObject);
begin
  BitBtn5.Font.Color := clRed;
end;

procedure TFormSetup.edPosAxisADCChange(Sender: TObject);
begin
  try
    //LAxisADC.PositionPercent := StrToInt(edPosAxisADC.Text);
  except
    //
  end;

end;

procedure TFormSetup.edPosAxisTempChange(Sender: TObject);
begin
  try
    //LAxisTemp.PositionPercent := StrToInt(edPosAxisTemp.Text);
  except
    //
  end;
end;

procedure TFormSetup.btnSetSrChetImpClick(Sender: TObject);
begin
  aSetSrChetImpExecute(sender);
end;

procedure TFormSetup.btnGetTTempClick(Sender: TObject);
begin
  aGetTTempExecute(sender);
end;

procedure TFormSetup.btnChoseU33Click(Sender: TObject);
var
  s, s1: RawByteString;
  sz: integer;
begin
  if not U33 then
    s1 := #$23#$42#$00#$57#$00#$00#$00#$01#$2A
  else
    s1 := #$23#$42#$00#$57#$00#$00#$00#$00#$2A;
  Port.Lock;
  try
    Port.SendData(@s1[1], Length(s1));
    if cbShowMemo.Checked then
      begin
        MemoRecv.Lines.Add('отправлено: [ ' + ByteArrayAsString(@(s1[1]), Length(s1))  +  ' ]');
      end;

    sz := 9;
    SetLength(s, sz);
    if Fport.RecieveDataWait(@(s[1]), sz, TimeOut) = icp_ok then
    begin
      if cbShowMemo.Checked then
        begin
          MemoRecv.Lines.Add('получено [ ' + ByteArrayAsString(@(s[1]), sz)  +  ' ]');
        end;
      if (s[1]=ansichar($01)) and (s[2]=ansichar($FF)) and (s[3]=ansichar($FF)) and (s[8]=#13) and (s[9]=#10) then
      begin
        if s1[8]=s[7] then
        begin
  //         Result := true;
          if s[7] = Ansichar($01) then
          begin
            btnChoseU33.Caption := '--->';
            U33 := true;
            Panel1.Caption := '3.3 V';
          end
          else
          begin
            btnChoseU33.Caption := '<---';
            U33 := false;
            Panel1.Caption := '0 V';
          end;
        end;
      end;
    end
    else
     begin
      if cbShowMemo.Checked then
        MemoRecv.Lines.Add('Нет ответа');
  //    Result := false;
    end;
  finally
    Port.Unlock;
  end;
end;


function TFormSetup.SetFloat(par, Ch: byte; valF: single): boolean;
type
  TFloatArrByte = array[0..SizeOf(Single) - 1] of Byte; //array[0..3] of Byte;
var
  PArrByte : ^TFloatArrByte;
  s1, s: RAwByteString;
  sz: integer;
begin
  DecimalSeparator := ',';
  PArrByte := @valF;
  //Теперь:
  s1 := #$00#$00#$00#$00;
  s1[4] := ansichar(PArrByte^[0]);// - младший байт переменной типа Single.
  s1[3] := ansichar(PArrByte^[1]);
  s1[2] := ansichar(PArrByte^[2]);
  s1[1] := ansichar(PArrByte^[3]);// - старший байт переменной типа Single.

  s := #$23 + ansichar(par)+ ansichar(Ch) + #$57 + s1  + #$2A;
  Port.Lock;
  try
    Port.SendData(@s[1], Length(s));
    if cbShowMemo.Checked then
      begin
        MemoRecv.Lines.Add('отправлено: [ ' + ByteArrayAsString(@(s[1]), Length(s))  +  ' ]');
      end;

    sz := 9;
    SetLength(s, sz);
    if Fport.RecieveDataWait(@(s[1]), sz, TimeOut) = icp_ok then
    begin
      if cbShowMemo.Checked then
        begin
          MemoRecv.Lines.Add('получено [ ' + ByteArrayAsString(@(s[1]), sz)  +  ' ]');
        end;
      if (s[1]=ansichar($01)) and (s[2]=ansichar($FF)) and (s[3]=ansichar($FF)) and (s[8]=#13) and (s[9]=#10) then
      begin
//        if s1=s[4]+s[5]+s[6]+s[7] then
//        begin
           Result := true;
//        end;
      end;
    end
    else
     begin
      if cbShowMemo.Checked then
        MemoRecv.Lines.Add('Нет ответа');
      Result := false;
    end;
  finally
    Port.Unlock;
  end;

end;

function TFormSetup.GetFloat(par, Ch: byte; var rez:single): boolean;
type
  TFloatArrByte = array[0..SizeOf(Single) - 1] of Byte; //array[0..3] of Byte;
var
  PArrByte : TFloatArrByte;
  s, s1: RawByteString;
  sz: integer;
begin
  Result := false;
  s1 := #$00#$00#$00#$00;
  s := #$23 + ansichar(par)+ ansichar(Ch) + #$52 + s1  + #$2A;

  Port.Lock;
  try
    Port.SendData(@s[1], Length(s));
    if cbShowMemo.Checked then
      begin
        MemoRecv.Lines.Add('отправлено: [ ' + ByteArrayAsString(@(s[1]), Length(s))  +  ' ]');
      end;
    sz := 9;
    SetLength(s, sz);
    if Fport.RecieveDataWait(@(s[1]), sz, TimeOut) = icp_ok then
    begin
      if cbShowMemo.Checked then
        begin
          MemoRecv.Lines.Add('получено [ ' + ByteArrayAsString(@(s[1]), sz)  +  ' ]');
        end;
      if (s[1]=ansichar($01)) and (s[2]=ansichar($FF)) and (s[3]=ansichar($FF)) and (s[8]=#13) and (s[9]=#10) then
      begin
        PArrByte[0] := byte(s[7]); //- младший байт переменной типа Single.
        PArrByte[1] := byte(s[6]);
        PArrByte[2] := byte(s[5]);
        PArrByte[3] := byte(s[4]); // - старший байт переменной типа Single.

        rez := single(PArrByte);
        Result := true;
      end;
    end
    else
     begin
      if cbShowMemo.Checked then
        MemoRecv.Lines.Add('Нет ответа');
      Result := false;
    end;
  finally
    Port.Unlock;
  end;


end;

function TFormSetup.SetUint32(par, Ch: byte; val: cardinal): boolean;
var
  s, s1: RawByteString;
  sz: integer;
begin
  s1 := #$00#$00#$00#$00;
  s1[4] := ansichar(byte(val));
  s1[3] := ansichar((val shr 8) and $FF);
  s1[2] := ansichar((val shr 16) and $FF);
  s1[1] := ansichar((val shr 24) and $FF);

  s := #$23 + ansichar(par)+ ansichar(Ch) + #$57 + s1  + #$2A;
  Port.Lock;
  try
    Port.SendData(@s[1], Length(s));
    if cbShowMemo.Checked then
      begin
        MemoRecv.Lines.Add('отправлено: [ ' + ByteArrayAsString(@(s[1]), Length(s))  +  ' ]');
      end;

    sz := 9;
    SetLength(s, sz);
    if Fport.RecieveDataWait(@(s[1]), sz, TimeOut) = icp_ok then
    begin
      if cbShowMemo.Checked then
        begin
          MemoRecv.Lines.Add('получено [ ' + ByteArrayAsString(@(s[1]), sz)  +  ' ]');
        end;
      if (s[1]=ansichar($01)) and (s[2]=ansichar($FF)) and (s[3]=ansichar($FF)) and (s[8]=#13) and (s[9]=#10) then
      begin
        if s1=s[4]+s[5]+s[6]+s[7] then
        begin
           Result := true;
        end;
      end;
    end
    else
     begin
      if cbShowMemo.Checked then
        MemoRecv.Lines.Add('Нет ответа');
      Result := false;
    end;
  finally
    Port.Unlock;
  end;
end;

procedure TFormSetup.ShowHidememo1Click(Sender: TObject);
begin
  if MemoRecv.Visible then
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
  end;
end;

function TFormSetup.GetUint32(par, Ch: byte; var rez: cardinal): boolean;
var
  s, s1: RawByteString;
  sz: integer;
begin
  Result := false;
  s1 := #$00#$00#$00#$00;
//  s1[4] := ansichar(byte(val));
//  s1[3] := ansichar((val shr 8) and $FF);
//  s1[2] := ansichar((val shr 16) and $FF);
//  s1[1] := ansichar((val shr 24) and $FF);

  s := #$23 + ansichar(par)+ ansichar(Ch) + #$52 + s1  + #$2A;
  Port.Lock;
  try
    Port.SendData(@s[1], Length(s));
    if cbShowMemo.Checked then
      begin
        MemoRecv.Lines.Add('отправлено: [ ' + ByteArrayAsString(@(s[1]), Length(s))  +  ' ]');
      end;

    sz := 9;
    SetLength(s, sz);
    if Fport.RecieveDataWait(@(s[1]), sz, TimeOut) = icp_ok then
    begin
      if cbShowMemo.Checked then
        begin
          MemoRecv.Lines.Add('получено [ ' + ByteArrayAsString(@(s[1]), sz)  +  ' ]');
        end;
      if (s[1]=ansichar($01)) and (s[2]=ansichar($FF)) and (s[3]=ansichar($FF)) and (s[8]=#13) and (s[9]=#10) then
      begin
         rez := (byte(s[4]) shl 24) + (byte(s[5]) shl 16) + (byte(s[6]) shl 8) + byte(s[7]);
         Result := true;
      end;
    end
    else
     begin
      if cbShowMemo.Checked then
        MemoRecv.Lines.Add('Нет ответа');
      Result := false;
    end;
  finally
    Port.Unlock;
  end;
end;

procedure TFormSetup.leLowLimitChange(Sender: TObject);
begin
  leLowLimit.Font.Color := clRed;
end;

procedure TFormSetup.leLowLimitEnter(Sender: TObject);
begin
  btnSetLimit.Default := true;
end;

procedure TFormSetup.leLowLimitExit(Sender: TObject);
begin
  btnSetLimit.Default := false;
end;

procedure TFormSetup.leADCMaxEnter(Sender: TObject);
begin
  bitbtn1.Default := true;
end;

procedure TFormSetup.leADCMaxExit(Sender: TObject);
begin
  bitbtn1.Default := false;
end;

procedure TFormSetup.leADCminEnter(Sender: TObject);
begin
  bitbtn4.Default := true;
end;

procedure TFormSetup.leADCminExit(Sender: TObject);
begin
  bitbtn4.Default := false;
end;

procedure TFormSetup.leGainChange(Sender: TObject);
begin
  leGain.Font.Color := clRed;
end;

procedure TFormSetup.leGainEnter(Sender: TObject);
begin
  btnSetGain.Default := true;
end;

procedure TFormSetup.leGainExit(Sender: TObject);
begin
  btnSetGain.Default := false;

end;

procedure TFormSetup.leKTermoChange(Sender: TObject);
begin
  leKTermo.Font.Color := clRed;
end;

procedure TFormSetup.leKTermoEnter(Sender: TObject);
begin
  btnSetKTermo.Default := true;
end;

procedure TFormSetup.leKTermoExit(Sender: TObject);
begin
  btnSetKTermo.Default := false;
end;

procedure TFormSetup.lePorogChange(Sender: TObject);
begin
  lePorog.Font.Color := clRed;
end;

procedure TFormSetup.lePorogEnter(Sender: TObject);
begin
  btnSetPorog.Default := true;
end;

procedure TFormSetup.lePorogExit(Sender: TObject);
begin
  btnSetPorog.Default := false;
end;

procedure TFormSetup.leSrADCChange(Sender: TObject);
begin
  leSrADC.Font.Color := clRed;
end;

procedure TFormSetup.leSrADCEnter(Sender: TObject);
begin
  btnSetSrADC.Default := true;
end;

procedure TFormSetup.leSrADCExit(Sender: TObject);
begin
  btnSetSrADC.Default := false;
end;

procedure TFormSetup.leSrChetImpChange(Sender: TObject);
begin
  leSrChetImp.Font.Color := clRed;
end;

procedure TFormSetup.leSrChetImpEnter(Sender: TObject);
begin
  btnSetSrChetImp.Default := true;
end;

procedure TFormSetup.leSrChetImpExit(Sender: TObject);
begin
  btnSetSrChetImp.Default := false;
end;

procedure TFormSetup.leSrTempChange(Sender: TObject);
begin
  leSrTemp.Font.Color := clRed;
end;

procedure TFormSetup.leSrTempEnter(Sender: TObject);
begin
  btnSetSrTemp.Default := true;
end;

procedure TFormSetup.leSrTempExit(Sender: TObject);
begin
  btnSetSrTemp.Default := false;
end;

procedure TFormSetup.leTChetImpChange(Sender: TObject);
begin
  leTChetImp.Font.Color := clRed;
end;

procedure TFormSetup.leTChetImpEnter(Sender: TObject);
begin
  btnSetTChetImp.Default := true;
end;

procedure TFormSetup.leTChetImpExit(Sender: TObject);
begin
  btnSetTChetImp.Default := false;
end;

procedure TFormSetup.leHiLimitChange(Sender: TObject);
begin
  leHiLimit.Font.Color := clRed;
end;

procedure TFormSetup.leHiLimitEnter(Sender: TObject);
begin
  btnSetLimit.Default := true;
end;

procedure TFormSetup.leHiLimitExit(Sender: TObject);
begin
  btnSetLimit.Default := false;
end;

procedure TFormSetup.leTTempChange(Sender: TObject);
begin
  leTTemp.Font.Color := clRed;
end;

procedure TFormSetup.leTTempEnter(Sender: TObject);
begin
  btnSetTTemp.Default := true;
end;

procedure TFormSetup.leTTempExit(Sender: TObject);
begin
  btnSetTTemp.Default := false;
end;

procedure TFormSetup.leUSiPMChange(Sender: TObject);
begin
  leUSiPM.Font.Color := clRed;
end;

procedure TFormSetup.leUSiPMEnter(Sender: TObject);
begin
  btnSetUSiPM.Default := true;
end;

procedure TFormSetup.leUSiPMExit(Sender: TObject);
begin
  btnSetUSiPM.Default := false;
end;

procedure TFormSetup.leUSmeTermoChange(Sender: TObject);
begin
    leUSmeTermo.Font.Color := clRed;
end;

procedure TFormSetup.leUSmeTermoEnter(Sender: TObject);
begin
    btnSetUSmeTermo.Default := true;
end;

procedure TFormSetup.leUSmeTermoExit(Sender: TObject);
begin
    btnSetUSmeTermo.Default := false;
end;

procedure TFormSetup.leYmaxEnter(Sender: TObject);
begin
  bitbtn2.Default := true;

end;

procedure TFormSetup.leYmaxExit(Sender: TObject);
begin
  bitbtn2.Default := false;

end;

procedure TFormSetup.leYminEnter(Sender: TObject);
begin
  bitbtn3.Default := true;

end;

procedure TFormSetup.leYminExit(Sender: TObject);
begin
  bitbtn3.Default := false;

end;

procedure TFormSetup.LoadIni;
var
  Fini: TIniFile;
  FNameIni: string;
begin
  FNameIni := ChangeFileExt(ParamStr(0), '.ini');

  if FileExists(FNameIni) then
  begin
    Fini := TIniFile.Create(FNameIni);
    try

      PopravkaPl := Fini.ReadFloat('Main', 'PopravkaPl', 0);
      Edit1.Text := FloatToStr(PopravkaPl);
      Bitbtn5.Click;
      TimeOut := Fini.ReadInteger('Main', 'TimeOut', 1200);
      Gain := Fini.ReadInteger('Param', 'Gain', 100);
      leGain.Text := IntToStr(Gain);
      UonSiPM := Fini.ReadInteger('Param', 'UonSiPM', 0);
      leUSiPM.Text := IntToStr(UonSiPM);
      TChetImp := Fini.ReadInteger('Param', 'TChetImp', 1001);
      leTChetImp.Text := IntToStr(TChetImp);
      TTemp := Fini.ReadInteger('Param', 'TTemp', 1000);
      leTTemp.Text := IntToStr(TTemp);

      U33 := Fini.ReadBool('Param', 'U33', true);

      Porog := Fini.ReadFloat('Param', 'Porog', 0);
      lePorog.Text := Format('%.2f', [Porog], FS);
      KTermo := Fini.ReadFloat('Param', 'KTermo', 0);
      leKTermo.Text := Format('%.1f', [KTermo], FS);
      USmeTermo := Fini.ReadFloat('Param', 'USmeTermo', 0);
      leUSmeTermo.Text := Format('%.1f', [USmeTermo], FS);

      srADC := Fini.ReadInteger('Param', 'srADC', 10 );
      lesrADC.Text := IntToStr(srADC);
      srTemp := Fini.ReadInteger('Param', 'srTemp', 10);
      lesrTemp.Text := IntToStr(srTemp);
      srChetImp := Fini.ReadInteger('Param', 'srChetImp', 10);
      lesrChetImp.Text := IntToStr(srChetImp);

      HiLimit := Fini.ReadInteger('Limits', 'HiLimit', 0);
      LowLimit := Fini.ReadInteger('Limits', 'LowLimit', 0);
      leHiLimit.Text := IntToStr(HiLimit);
      leLowLimit.Text := IntToStr(LowLimit);
      btnSetLimit.Click;
    finally
      Fini.Free;
    end;
  end;
end;

procedure TFormSetup.N1Click(Sender: TObject);
var
  ymax: double;
begin
  ChartTempN.LeftAxis.Automatic := false;
  ymax := StrToFloat(InputBox('Enter maximum y','Max Y:', FloatToStr(ChartTempN.LeftAxis.Maximum)));
  ChartTempN.LeftAxis.Maximum := ymax;
end;

procedure TFormSetup.N2Click(Sender: TObject);
var
  ymin: double;
begin
  ChartTempN.LeftAxis.Automatic := false;
  ymin := StrToFloat(InputBox('Enter minimum y','Min Y:', FloatToStr(ChartTempN.LeftAxis.Minimum)));
  ChartTempN.LeftAxis.Minimum := ymin;
end;

procedure TFormSetup.N5Click(Sender: TObject);
begin
  ChartTempN.LeftAxis.Automatic := true;
end;

procedure TFormSetup.N6Click(Sender: TObject);
begin
  ChartTempN.BottomAxis.Automatic := true;
end;

procedure TFormSetup.SetPort(const Value: TMustComPort);
begin
  FPort := Value;
end;

procedure TFormSetup.SaveIni;
var
  Fini: TIniFile;
  FNameIni: string;
begin
  FNameIni := ChangeFileExt(ParamStr(0), '.ini');
  Fini := TIniFile.Create(FNameIni);
  try
    Fini.WriteFloat('Main', 'PopravkaPl', PopravkaPl);
    Fini.WriteInteger('Main', 'TimeOut', TimeOut);
    Fini.WriteInteger('Param', 'Gain', Gain);
    Fini.WriteInteger('Param', 'UonSiPM', UonSiPM);
    Fini.WriteInteger('Param', 'TChetImp', TChetImp);
    Fini.WriteInteger('Param', 'TTemp', TTemp);

    Fini.WriteBool('Param', 'U33', U33);

    Fini.WriteFloat('Param', 'Porog', Porog);
    Fini.WriteFloat('Param', 'KTermo', KTermo);
    Fini.WriteFloat('Param', 'USmeTermo', USmeTermo);

    Fini.WriteInteger('Param', 'srADC', srADC);
    Fini.WriteInteger('Param', 'srTemp', srTemp);
    Fini.WriteInteger('Param', 'srChetImp', srChetImp);

    Fini.WriteInteger('Limits', 'HiLimit', HiLimit);
    Fini.WriteInteger('Limits', 'LowLimit', LowLimit);
  finally
    Fini.Free;
  end;
end;

procedure TFormSetup.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
//  if MessageDlg('Сохранить настройки в ini-file?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
//  begin
//    SaveIni;
//  end;
  canClose := true;
end;

procedure TFormSetup.FormCreate(Sender: TObject);

begin
  MakeIndependentWindow(Handle);


  TimeOut := 1200; //from ini

  //параметры прибора
  U33 := true; //btnChose.Click устанавливает в соответствии с этим флагом
  //параметры из ini и установить в прибор(по FormSetup.Show?)!!!
  LoadIni;

  lePorog.Font.Color := clBlack;
  leKTermo.Font.Color := clBlack;
  leUSmeTermo.Font.Color := clBlack;
  {
    Porog: single; //0..3,3  //Par 0x44, Ch 1
    Gain, UonSiPM: cardinal; //0..255 //Par 0x44, Ch 3//Par 0x44, Ch 4
    U33: Boolean; //Par 0x42 -запись1=On 3,3 V, запись 0 = 0V (Off 3,3V)
    TChetImp: cardinal; //Par 0x47
    TTemp: cardinal; //Par 0x45


    KTermo, USmeTermo: single; //Par 0x4B //Par 0x4C

    srADC, srT, srChetImp: cardinal; //Par 0x30 //Par 0x31 //Par 0x32    //0..10

  }
//  !!!!! Иногда на учтановку количества элементов для усреднения температуры прибор вдруг не отвечает!!! \
// и после этого не отвечает ни на один запрос!!пока не сбросишь питание! ! кнопка btnSetSrTemp, запрос \0x23\0x31\0x00\0x57\xx xx xx xx \0x2A
// иногда долго отвечает на этот запрос - и 2 сек таймаут не помог

end;

procedure TFormSetup.Timer1Timer(Sender: TObject);
begin
  Timer1.Enabled := false;
  if false then //MessageDlg('Загрузить в прибор настройки из ini-file? (No - настройки будут прочитаны из прибора)', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    LoadIni;
  //    StatusBar1.SimpleText := '';
    Application.ProcessMessages;
    Sleep(1);
    U33 := not U33; //чтобы верно установилось по кнопке:
    btnSetAll.Click;
//    StatusBar1.SimpleText := 'Параметры установленны в прибор';
  end
  else
  begin
    btnGetAll.Click;
//    StatusBar1.SimpleText := 'Параметры считаны из прибора';
  end;

end;


procedure TFormSetup.FormShow(Sender: TObject);
begin
{  LaxisTemp := ChartTempN.CustomAxes.Add as TChartAxis;
  LaxisADC := ChartTempN.CustomAxes.Add as TChartAxis;
  LaxisTemp.PositionPercent := 5;
  LaxisADC.PositionPercent := 10;
//  LaxisTemp.
  Series1.CustomVertAxis := LaxisTemp;
  Series2.CustomVertAxis := LaxisADC;
//  LaxisTemp.LabelsFont.Color := ColorBoxTemp.Selected;
  LaxisTemp.LabelsFont.Color := Series1.Color;
  LaxisADC.LabelsFont.Color := Series2.Color;
  LaxisTemp.Grid.Color := Series1.Color;
  LaxisADC.Grid.Color := Series2.Color;
  LaxisTemp.Axis.Color := Series1.Color;
  LaxisADC.Axis.Color := Series2.Color;
 }
  activeControl := btnGetAll;
//  ChartTempN.Title.Visible := true;
  ChartTempN.RightAxis.Visible := true;
//  ChartADCN.Title.Visible := true;
//  LaxisADC.Visible := false;
//  LaxisTemp.Visible := false;
  ChartTempN.LeftAxis.Visible := true;
  ChartTempN.LeftAxis.Grid.Color := Series1.Color;
  ChartTempN.LeftAxis.LabelsFont.Color := Series1.Color;

  Timer1.Enabled := true;

end;

end.
