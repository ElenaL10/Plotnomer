unit UPlotnomerFr;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.Menus, UFr, UFS;

type
  TFormMain = class(TForm)
    StatusBar1: TStatusBar;
    FramePlotnomer1: TFramePlotnomer;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    Open1: TMenuItem;
    Setup1: TMenuItem;
    ShowHidesendpanel1: TMenuItem;
    OpenOnlyPlotn1: TMenuItem;
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure WMPowerBroadcast(var Msg: TMessage); message WM_POWERBROADCAST;
    procedure Open1Click(Sender: TObject);
    procedure ShowHidesendpanel1Click(Sender: TObject);
    procedure OpenOnlyPlotn1Click(Sender: TObject);
    procedure FramePlotnomer1btnStartClick(Sender: TObject);
    procedure FormShow(Sender: TObject);

  private
  public
    { Public declarations }
  end;

var
  FormMain: TFormMain;


implementation

{$R *.dfm}

uses UOpenData;

procedure TFormMain.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if FramePlotnomer1.ThrData1 <> nil then
     FramePlotnomer1.btnStop.Click;

  while (FramePlotnomer1.ThrData1<>nil) do
  begin
    Sleep(10);
  end;

  if FramePlotnomer1.FCalibr.Visible then
    FramePlotnomer1.FCalibr.Close;

  FramePlotnomer1.SaveIniFr;

  CanClose := true;


end;

procedure TFormMain.FormShow(Sender: TObject);
begin
 Application.Title := 'Плотномер';
end;

procedure TFormMain.FramePlotnomer1btnStartClick(Sender: TObject);
begin
  FramePlotnomer1.btnStartClick(Sender);

end;

procedure TFormMain.Open1Click(Sender: TObject);
var
  f: TFOpenData;
begin
  f := TFOpenData.Create(Application);
  f.OnlyPlotn := false;
  f.Show;
end;

procedure TFormMain.OpenOnlyPlotn1Click(Sender: TObject);
var
  f: TFOpenData;
begin
  f := TFOpenData.Create(Application);
  f.OnlyPlotn := true;
  f.Show;
end;

procedure TFormMain.ShowHidesendpanel1Click(Sender: TObject);
begin
 { if FramePlotnomer1.MemoRecv.Visible then
  begin
    FramePlotnomer1.MemoRecv.Visible := false;
    FramePlotnomer1.cbShowMemo.Checked := false;
    FramePlotnomer1.cbShowMemo.Visible := false;
  end
  else
  begin
    FramePlotnomer1.MemoRecv.Visible := true;
    FramePlotnomer1.cbShowMemo.Checked := true;
    FramePlotnomer1.cbShowMemo.Visible := true;
  end;
}
end;

procedure TFormMain.WMPowerBroadcast(var Msg: TMessage);
begin
inherited;

  if Msg.Wparam = PBT_APMQUERYSUSPEND then
    Msg.Result := BROADCAST_QUERY_DENY;

end;

end.
