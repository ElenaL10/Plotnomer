object FOpenData: TFOpenData
  Left = 0
  Top = 0
  Caption = #1055#1088#1086#1089#1084#1086#1090#1088' '#1089#1086#1093#1088#1072#1085#1077#1085#1085#1099#1093' '#1076#1072#1085#1085#1099#1093
  ClientHeight = 654
  ClientWidth = 1236
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1236
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 14
      Width = 84
      Height = 13
      Caption = #1054#1090#1082#1088#1099#1090' '#1092#1072#1081#1083': '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 120
      Top = 14
      Width = 3
      Height = 13
    end
    object btnPanVisible: TBitBtn
      Left = 1196
      Top = 3
      Width = 35
      Height = 35
      Caption = '->'
      TabOrder = 0
      OnClick = btnPanVisibleClick
    end
  end
  object GridPanel1: TGridPanel
    Left = 0
    Top = 41
    Width = 1080
    Height = 613
    Align = alClient
    Caption = 'GridPanel1'
    ColumnCollection = <
      item
        Value = 50.000000000000000000
      end
      item
        Value = 50.000000000000000000
      end>
    ControlCollection = <
      item
        Column = 0
        ColumnSpan = 2
        Control = ChartSchet
        Row = 0
      end
      item
        Column = 0
        Control = ChartTemp
        Row = 1
      end
      item
        Column = 1
        Control = ChartADC
        Row = 1
      end>
    RowCollection = <
      item
        Value = 50.000000000000000000
      end
      item
        Value = 50.000000000000000000
      end>
    TabOrder = 1
    object ChartSchet: TChartEx
      Left = 1
      Top = 1
      Width = 1078
      Height = 305
      Legend.Visible = False
      Title.Text.Strings = (
        #1057#1095#1105#1090)
      Title.Visible = False
      BottomAxis.DateTimeFormat = 'h.MM.ss'
      BottomAxis.Grid.Color = clMedGray
      BottomAxis.Grid.SmallDots = True
      BottomAxis.Title.Caption = #1042#1088#1077#1084#1103', '#1095'.'#1084#1084'.'#1089#1089
      LeftAxis.Grid.Color = clMedGray
      LeftAxis.Grid.SmallDots = True
      LeftAxis.Title.Caption = #1057#1095#1105#1090
      RightAxis.Visible = False
      TopAxis.Visible = False
      View3D = False
      View3DWalls = False
      Zoom.Pen.Color = clAqua
      Align = alClient
      BevelOuter = bvNone
      Color = clWhite
      TabOrder = 0
      Areas = <>
      Lines = <>
      LineTextFmt = '%.2f'
      ColorPaletteIndex = 13
      object Series2: TLineSeries
        Marks.Arrow.Visible = True
        Marks.Callout.Brush.Color = clBlack
        Marks.Callout.Arrow.Visible = True
        Marks.Visible = False
        Pointer.Brush.Gradient.EndColor = 10708548
        Pointer.Gradient.EndColor = 10708548
        Pointer.InflateMargins = True
        Pointer.Style = psDiamond
        Pointer.Visible = True
        XValues.DateTime = True
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
      end
    end
    object ChartTemp: TChartEx
      Left = 1
      Top = 306
      Width = 539
      Height = 306
      Legend.Visible = False
      Title.Text.Strings = (
        #1058#1077#1084#1087#1077#1088#1072#1090#1091#1088#1072)
      Title.Visible = False
      BottomAxis.DateTimeFormat = 'h.MM.ss'
      BottomAxis.Grid.Color = clMedGray
      BottomAxis.Grid.SmallDots = True
      BottomAxis.Title.Caption = #1042#1088#1077#1084#1103', '#1095'.'#1084#1084'.'#1089#1089
      LeftAxis.Grid.Color = clMedGray
      LeftAxis.Grid.SmallDots = True
      LeftAxis.Title.Caption = #1058#1077#1084#1087#1077#1088#1072#1090#1091#1088#1072', '#1075#1088#1072#1076
      RightAxis.Visible = False
      TopAxis.Visible = False
      View3D = False
      View3DWalls = False
      Zoom.Pen.Color = clAqua
      Align = alClient
      BevelOuter = bvNone
      Color = clWhite
      TabOrder = 1
      Areas = <>
      Lines = <>
      LineTextFmt = '%.2f'
      ColorPaletteIndex = 13
      object Series3: TLineSeries
        Marks.Arrow.Visible = True
        Marks.Callout.Brush.Color = clBlack
        Marks.Callout.Arrow.Visible = True
        Marks.Visible = False
        Pointer.Brush.Gradient.EndColor = 10708548
        Pointer.Gradient.EndColor = 10708548
        Pointer.InflateMargins = True
        Pointer.Style = psDiamond
        Pointer.Visible = True
        XValues.DateTime = True
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
      end
    end
    object ChartADC: TChartEx
      Left = 540
      Top = 306
      Width = 539
      Height = 306
      Legend.Visible = False
      Title.Text.Strings = (
        #1040#1062#1055)
      Title.Visible = False
      BottomAxis.DateTimeFormat = 'h.MM.ss'
      BottomAxis.Grid.Color = clMedGray
      BottomAxis.Grid.SmallDots = True
      BottomAxis.Title.Caption = #1042#1088#1077#1084#1103', '#1095'.'#1084#1084'.'#1089#1089
      LeftAxis.Grid.Color = clMedGray
      LeftAxis.Grid.SmallDots = True
      LeftAxis.Title.Caption = #1053#1072#1087#1088#1103#1078#1077#1085#1080#1077', '#1042
      RightAxis.Visible = False
      TopAxis.Visible = False
      View3D = False
      View3DWalls = False
      Zoom.Pen.Color = clAqua
      Align = alClient
      BevelOuter = bvNone
      Color = clWhite
      TabOrder = 2
      Areas = <>
      Lines = <>
      LineTextFmt = '%.2f'
      ColorPaletteIndex = 13
      object Series1: TLineSeries
        Marks.Arrow.Visible = True
        Marks.Callout.Brush.Color = clBlack
        Marks.Callout.Arrow.Visible = True
        Marks.Visible = False
        Pointer.Brush.Gradient.EndColor = 10708548
        Pointer.Gradient.EndColor = 10708548
        Pointer.InflateMargins = True
        Pointer.Style = psDiamond
        Pointer.Visible = True
        XValues.DateTime = True
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
      end
    end
  end
  object Panel2: TPanel
    Left = 1080
    Top = 41
    Width = 156
    Height = 613
    Align = alRight
    TabOrder = 2
    object GroupBox4: TGroupBox
      Left = -1
      Top = 1
      Width = 156
      Height = 611
      Align = alRight
      Caption = #1052#1072#1089#1096#1090#1072#1073#1080#1088#1086#1074#1072#1085#1080#1077' '#1075#1088#1072#1092#1080#1082#1072
      TabOrder = 0
      object BitBtn4: TBitBtn
        Left = 2
        Top = 584
        Width = 152
        Height = 25
        Align = alBottom
        Caption = #1057#1073#1086#1088#1089' Zoom-'#1072
        TabOrder = 0
        OnClick = BitBtn4Click
      end
      object rgZoom: TRadioGroup
        Left = 6
        Top = 24
        Width = 147
        Height = 113
        Caption = ' '#1053#1072' '#1101#1082#1088#1072#1085': '
        Items.Strings = (
          #1042#1077#1089#1100' '#1076#1077#1085#1100
          #1055#1086#1089#1083#1077#1076#1085#1080#1081' '#1095#1072#1089
          #1055#1086#1089#1083#1077#1076#1085#1080#1077' 10 '#1084#1080#1085
          #1055#1086#1089#1083#1077#1076#1085#1103#1103' '#1084#1080#1085#1091#1090#1072)
        TabOrder = 1
        OnClick = rgZoomClick
      end
      object GroupBox5: TGroupBox
        Left = 6
        Top = 143
        Width = 147
        Height = 435
        Caption = #1052#1072#1089#1096#1090#1072#1073
        TabOrder = 2
        object cbAutoScaleX: TCheckBox
          Left = 16
          Top = 24
          Width = 128
          Height = 17
          Caption = #1040#1074#1090#1086' '#1042#1088#1077#1084#1103
          Checked = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          State = cbChecked
          TabOrder = 0
          OnClick = cbAutoScaleXClick
        end
        object cbAutoScaleY: TCheckBox
          Left = 16
          Top = 48
          Width = 128
          Height = 17
          Caption = #1040#1074#1090#1086'  '#1057#1095#1077#1090
          Checked = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          State = cbChecked
          TabOrder = 1
          OnClick = cbAutoScaleYClick
        end
        object leYmin: TLabeledEdit
          Left = 16
          Top = 133
          Width = 89
          Height = 21
          EditLabel.Width = 70
          EditLabel.Height = 13
          EditLabel.Caption = #1057#1095#1077#1090' '#1084#1080#1085#1080#1084#1091#1084
          TabOrder = 2
          Text = '0'
          OnEnter = leYminEnter
          OnExit = leYminExit
        end
        object leYmax: TLabeledEdit
          Left = 16
          Top = 91
          Width = 89
          Height = 21
          EditLabel.Width = 75
          EditLabel.Height = 13
          EditLabel.Caption = #1057#1095#1077#1090' '#1084#1072#1082#1089#1080#1084#1091#1084
          TabOrder = 3
          Text = '100000'
          OnEnter = leYmaxEnter
          OnExit = leYmaxExit
        end
        object btnSetSchetMax: TBitBtn
          Left = 111
          Top = 87
          Width = 33
          Height = 25
          Caption = 'Set'
          TabOrder = 4
          OnClick = btnSetSchetMaxClick
        end
        object btnSetSchetMin: TBitBtn
          Left = 111
          Top = 129
          Width = 33
          Height = 25
          Caption = 'Set'
          TabOrder = 5
          OnClick = btnSetSchetMinClick
        end
        object CbAutoTemp: TCheckBox
          Left = 16
          Top = 176
          Width = 128
          Height = 17
          Caption = #1040#1074#1090#1086' '#1058#1077#1084#1087#1077#1088#1072#1090#1091#1088#1072
          Checked = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          State = cbChecked
          TabOrder = 6
          OnClick = CbAutoTempClick
        end
        object leTempMax: TLabeledEdit
          Left = 16
          Top = 219
          Width = 89
          Height = 21
          EditLabel.Width = 116
          EditLabel.Height = 13
          EditLabel.Caption = #1058#1077#1084#1087#1077#1088#1072#1090#1091#1088#1072' '#1084#1072#1082#1089#1080#1084#1091#1084
          TabOrder = 7
          Text = '100'
          OnEnter = leTempMaxEnter
          OnExit = leTempMaxExit
        end
        object btnSetTempMax: TBitBtn
          Left = 111
          Top = 217
          Width = 33
          Height = 25
          Caption = 'Set'
          TabOrder = 8
          OnClick = btnSetTempMaxClick
        end
        object btnSetTempMin: TBitBtn
          Left = 111
          Top = 257
          Width = 33
          Height = 25
          Caption = 'Set'
          TabOrder = 9
          OnClick = btnSetTempMinClick
        end
        object leTempMin: TLabeledEdit
          Left = 16
          Top = 261
          Width = 89
          Height = 21
          EditLabel.Width = 111
          EditLabel.Height = 13
          EditLabel.Caption = #1058#1077#1084#1087#1077#1088#1072#1090#1091#1088#1072' '#1084#1080#1085#1080#1084#1091#1084
          TabOrder = 10
          Text = '0'
          OnEnter = leTempMinEnter
          OnExit = leTempMinExit
        end
        object cbAutoADC: TCheckBox
          Left = 11
          Top = 312
          Width = 128
          Height = 17
          Caption = #1040#1074#1090#1086' '#1040#1062#1055
          Checked = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
          State = cbChecked
          TabOrder = 11
          OnClick = cbAutoADCClick
        end
        object leADCMax: TLabeledEdit
          Left = 16
          Top = 355
          Width = 89
          Height = 21
          EditLabel.Width = 72
          EditLabel.Height = 13
          EditLabel.Caption = #1040#1062#1055' '#1084#1072#1082#1089#1080#1084#1091#1084
          TabOrder = 12
          Text = '100'
          OnEnter = leADCMaxEnter
          OnExit = leADCMaxExit
        end
        object btnSetADCMax: TBitBtn
          Left = 111
          Top = 351
          Width = 33
          Height = 25
          Caption = 'Set'
          TabOrder = 13
          OnClick = btnSetADCMaxClick
        end
        object btnSetADCMin: TBitBtn
          Left = 111
          Top = 393
          Width = 33
          Height = 25
          Caption = 'Set'
          TabOrder = 14
          OnClick = btnSetADCMinClick
        end
        object leADCMin: TLabeledEdit
          Left = 16
          Top = 397
          Width = 89
          Height = 21
          EditLabel.Width = 67
          EditLabel.Height = 13
          EditLabel.Caption = #1040#1062#1055' '#1084#1080#1085#1080#1084#1091#1084
          TabOrder = 15
          Text = '0'
          OnEnter = leADCMinEnter
          OnExit = leADCMinExit
        end
      end
    end
  end
  object od1: TOpenDialog
    DefaultExt = '*.csv'
    Filter = 'Data files|*.csv|All files|*.*'
    Left = 120
    Top = 40
  end
  object MainMenu1: TMainMenu
    Left = 240
    Top = 24
    object Open1: TMenuItem
      Caption = 'Open..'
      OnClick = Open1Click
    end
  end
end
