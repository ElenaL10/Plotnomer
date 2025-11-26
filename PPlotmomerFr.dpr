program PPlotmomerFr;

uses
  Vcl.Forms,
  UPlotnomerFr in 'UPlotnomerFr.pas' {FormMain},
  UFr in 'UFr.pas' {FramePlotnomer: TFrame},
  UThrData in 'UThrData.pas',
  UNastrFr in 'UNastrFr.pas' {FormSetup},
  UFS in 'UFS.pas',
  UOpenData in 'UOpenData.pas' {FOpenData},
  UCalibr in 'UCalibr.pas' {FCalibr},
  UCalibrPoint in 'UCalibrPoint.pas',
  UMinimazedChildForms in 'UMinimazedChildForms.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormMain, FormMain);
  Application.Run;
end.
