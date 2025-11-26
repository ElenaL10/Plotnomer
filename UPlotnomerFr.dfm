object FormMain: TFormMain
  Left = 0
  Top = 0
  Caption = #1055#1083#1086#1090#1085#1086#1084#1077#1088
  ClientHeight = 757
  ClientWidth = 1095
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  WindowState = wsMaximized
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 738
    Width = 1095
    Height = 19
    Panels = <>
  end
  inline FramePlotnomer1: TFramePlotnomer
    Left = 0
    Top = 0
    Width = 1095
    Height = 738
    Align = alClient
    PopupMenu = FramePlotnomer1.PopupMenu1
    TabOrder = 1
    ExplicitWidth = 1095
    ExplicitHeight = 738
    inherited COM: TGroupBox
      Width = 1095
      ExplicitWidth = 1095
      inherited Panel2: TPanel
        Left = 829
        ExplicitLeft = 829
      end
    end
    inherited StatusBar1: TStatusBar
      Top = 719
      Width = 1095
      ExplicitTop = 719
      ExplicitWidth = 1095
    end
    inherited GroupBox3: TGroupBox
      Width = 1095
      ExplicitWidth = 1095
      inherited btnStart: TBitBtn
        OnClick = FramePlotnomer1btnStartClick
      end
      inherited Panel3: TPanel
        Left = 705
        ExplicitLeft = 705
      end
    end
    inherited Panel1: TPanel
      Width = 1095
      Height = 571
      ExplicitWidth = 1095
      ExplicitHeight = 571
      inherited GroupBox4: TGroupBox
        Left = 925
        Height = 569
        ExplicitLeft = 925
        ExplicitHeight = 569
        inherited BitBtn4: TBitBtn
          Top = 411
          ExplicitTop = 411
        end
        inherited Panel4: TPanel
          Top = 510
          ExplicitTop = 510
        end
        inherited GroupBox6: TGroupBox
          Top = 436
          ExplicitTop = 436
        end
      end
      inherited ChartChetImp: TChartEx
        Width = 924
        Height = 569
        ExplicitWidth = 924
        ExplicitHeight = 569
        inherited GroupBox2: TGroupBox
          Top = 493
          Width = 924
          ExplicitTop = 493
          ExplicitWidth = 924
        end
        inherited Series1: TFastLineSeries
          LinePen.Width = 1
        end
      end
    end
    inherited PopupMenu1: TPopupMenu
      inherited ShowhideGraf1: TMenuItem
        Caption = 'Show/Hide graf Temp, ADC'
      end
    end
  end
  object MainMenu1: TMainMenu
    Left = 48
    Top = 24
    object File1: TMenuItem
      Caption = '&'#1060#1072#1081#1083
      object Open1: TMenuItem
        Caption = '&'#1054#1090#1082#1088#1099#1090#1100'...'
        OnClick = Open1Click
      end
      object OpenOnlyPlotn1: TMenuItem
        Caption = #1054#1090#1082#1088#1099#1090#1100' '#1090#1086#1083#1100#1082#1086' &'#1087#1083#1086#1090#1085#1086#1089#1090#1100'...'
        OnClick = OpenOnlyPlotn1Click
      end
    end
    object Setup1: TMenuItem
      Caption = 'Setup'
      Visible = False
      object ShowHidesendpanel1: TMenuItem
        Caption = 'Show\Hide SendCmd panel...'
        Visible = False
        OnClick = ShowHidesendpanel1Click
      end
    end
  end
end
