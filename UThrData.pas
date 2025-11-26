unit UThrData;

interface

uses System.Classes, System.SysUtils, UMustComPort;

type
  TStructAns = Record
    ADC: single;
    Chet: cardinal;
    Temp: single;
    Time: double;
    TNow: TDateTime;
  End;

type
  EXECUTION_STATE = LongWord;//DWORD;
const
  ES_SYSTEM_REQUIRED = $00000001;
  ES_DISPLAY_REQUIRED = $00000002;
  ES_USER_PRESENT = $00000004;
  ES_AWAYMODE_REQUIRED = $00000040;
  ES_CONTINUOUS = $80000000;
function SetThreadExecutionState(esFlags: EXECUTION_STATE): EXECUTION_STATE;
  stdcall; external 'kernel32.dll' name 'SetThreadExecutionState';

type ThrData = class(TThread)
  private
    FTOWaitFirst: integer;
    FTtimer: Int64;
    FTimeRun: Int64;

    FThrPort: TMustComPort;
    FThrContinios: boolean;

    FGetData: TNotifyEvent;
    FAns: TStructAns;

    procedure SetFTtimer(val: Int64);
    procedure SetFTimeRun(val: Int64);

    procedure ThrGetData;

  protected
    procedure Execute; override;

  public
    constructor Create(FFPort: TMustComPort; TOWaitFirst: integer; fContinios: boolean);
//    destructor Destroy; override;

    property Ans: TStructAns read FAns;
    property TtimerMilliSecs: Int64 read FTtimer write SetFTtimer;
    property TimeRunSecs: Int64 read FTimeRun write SetFTimeRun;

    property OnGetData: TNotifyEvent read FGetData write FGetData;
end;

implementation

uses
  System.DateUtils;

{ ThrSpectr }

constructor ThrData.Create(FFPort: TMustComPort; TOWaitFirst: integer; fContinios: boolean);
begin
  inherited Create(True);

  FThrPort := FFPort;
  FTOWaitFirst := TOWaitFirst;
  FThrContinios := fContinios;
end;

procedure ThrData.Execute;
var
  FTStart, dt: TDateTime;
begin
  inherited;

  if SetThreadExecutionState(ES_CONTINUOUS or ES_SYSTEM_REQUIRED or  ES_AWAYMODE_REQUIRED) <> 0 then
  try
    dt := 0;
    FTStart := Now;
    while (FThrContinios or (SecondsBetween(now, FTStart) < TimeRunSecs+ Round(TtimerMilliSecs/1000))) and not Terminated do
    begin
      if MilliSecondsBetween(Now, dt) > TtimerMilliSecs then
      begin
  //      dt := Now;
        FAns.Time := MilliSecondsBetween(now, FTStart)/1000;
        //DateTimeToString(FAns.TNow, 'hh:MM:ss', Now);
        FAns.TNow := now;
        ThrGetData;
        dt := Now;
      end;
      Sleep(100);
    end;
  finally
    SetThreadExecutionState(ES_CONTINUOUS);
  end;
end;

procedure ThrData.SetFTimeRun(val: Int64);
begin
  FTimeRun := val;
end;

procedure ThrData.SetFTtimer(val: Int64);
begin
  FTtimer := val;
end;

procedure ThrData.ThrGetData;
type
  TFloatArrByte = array[0..SizeOf(Single) - 1] of Byte; //array[0..3] of Byte;
var
  PArrByte : TFloatArrByte;
  s: RawByteString;
  sz: integer;
begin
  FThrPort.Lock;
  try
    //Get Chet
    s := #$23#$54#$00#$52#$00#$00#$00#$00#$2A;
    FThrPort.SendData(@s[1], Length(s));
    sz := 9;
    SetLength(s, sz);
    if FThrport.RecieveDataWait(@(s[1]), sz, FTOWaitFirst) = icp_ok then
    begin
      if (s[1]=ansichar($01)) and (s[2]=ansichar($FF)) and (s[3]=ansichar($FF)) and (s[8]=#13) and (s[9]=#10) then
      begin
         FAns.Chet := (byte(s[4]) shl 24) + (byte(s[5]) shl 16) + (byte(s[6]) shl 8) + byte(s[7]);
      end;
    end
    else
     begin
       FAns.Chet := 0;
     end;
    //Get Temp
    s := #$23#$43#$00#$52#$00#$00#$00#$00#$2A;
    FThrPort.SendData(@s[1], Length(s));
    sz := 9;
    SetLength(s, sz);
    if FThrport.RecieveDataWait(@(s[1]), sz, FTOWaitFirst) = icp_ok then
    begin
      if (s[1]=ansichar($01)) and (s[2]=ansichar($FF)) and (s[3]=ansichar($FF)) and (s[8]=#13) and (s[9]=#10) then
      begin
        PArrByte[0] := byte(s[7]); //- младший байт переменной типа Single.
        PArrByte[1] := byte(s[6]);
        PArrByte[2] := byte(s[5]);
        PArrByte[3] := byte(s[4]); // - старший байт переменной типа Single.

        FAns.Temp := single(PArrByte);
      end;
    end
    else
     begin
       FAns.Temp := 0;
     end;
    //Get ADC
    s := #$23#$41#$00#$52#$00#$00#$00#$00#$2A;
    FThrPort.SendData(@s[1], Length(s));
    sz := 9;
    SetLength(s, sz);
    if FThrport.RecieveDataWait(@(s[1]), sz, FTOWaitFirst) = icp_ok then
    begin
      if (s[1]=ansichar($01)) and (s[2]=ansichar($FF)) and (s[3]=ansichar($FF)) and (s[8]=#13) and (s[9]=#10) then
      begin
        PArrByte[0] := byte(s[7]); //- младший байт переменной типа Single.
        PArrByte[1] := byte(s[6]);
        PArrByte[2] := byte(s[5]);
        PArrByte[3] := byte(s[4]); // - старший байт переменной типа Single.

        FAns.ADC := single(PArrByte); //*20; - не так как в программе получается
      end;
    end
    else
     begin
       FAns.ADC := 0;
     end;
  finally
    FThrPort.Unlock;
  end;
  Synchronize(procedure
    begin
      if Assigned(FGetData) then
      FGetData(self);
    end);
end;


end.
