unit UFS;

interface
uses SySUtils;
var
  FS: TFormatSettings;
implementation

initialization
  FS := FormatSettings;
  FS.DecimalSeparator := ',';
end.
