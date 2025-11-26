unit UMinimazedChildForms;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls;

procedure MakeIndependentWindow(myHandle: THandle);

implementation

procedure MakeIndependentWindow(myHandle: THandle);
var
  OldStyle, NewStyle: LongInt;
begin
  // —охран€ем текущий стиль
  OldStyle := GetWindowLong(myHandle, GWL_EXSTYLE);

  // ”бираем признак дочернего окна и добавл€ем признак независимого
  NewStyle := OldStyle;
  NewStyle := NewStyle and not WS_EX_TOOLWINDOW;  // ”бираем стиль инструментального окна
  NewStyle := NewStyle or WS_EX_APPWINDOW;        // ƒобавл€ем признак приложени€

  if OldStyle <> NewStyle then
  begin
    SetWindowLong(myHandle, GWL_EXSTYLE, NewStyle);

    // ѕринудительно обновл€ем панель задач
    SetWindowPos(myHandle, 0, 0, 0, 0, 0,
      SWP_NOACTIVATE or SWP_NOMOVE or SWP_NOSIZE or SWP_NOZORDER or SWP_FRAMECHANGED);
  end;

  // ”станавливаем родител€ как рабочий стол
  SetWindowLong(myHandle, GWL_HWNDPARENT, 0);
end;
end.
