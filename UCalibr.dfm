object FCalibr: TFCalibr
  Left = 0
  Top = 0
  Caption = #1050#1072#1083#1080#1073#1088#1086#1074#1082#1072
  ClientHeight = 676
  ClientWidth = 1006
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 1006
    Height = 185
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 26
      Top = 159
      Width = 175
      Height = 13
      Caption = #1050#1072#1083#1080#1073#1088#1086#1074#1086#1095#1085#1099#1081' '#1082#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090' k = '
      Visible = False
    end
    object Label2: TLabel
      Left = 203
      Top = 159
      Width = 3
      Height = 13
    end
    object ShapeCalibr: TShape
      Left = 26
      Top = 32
      Width = 37
      Height = 33
      Brush.Color = clLime
      Shape = stCircle
    end
    object leP1: TLabeledEdit
      Left = 184
      Top = 24
      Width = 121
      Height = 21
      EditLabel.Width = 88
      EditLabel.Height = 13
      EditLabel.Caption = #1055#1083#1086#1090#1085#1086#1089#1090#1100', '#1082#1075'/'#1084'3'
      LabelPosition = lpLeft
      LabelSpacing = 10
      TabOrder = 0
      Text = '1000'
    end
    object leP2: TLabeledEdit
      Left = 184
      Top = 51
      Width = 121
      Height = 21
      EditLabel.Width = 88
      EditLabel.Height = 13
      EditLabel.Caption = #1055#1083#1086#1090#1085#1086#1089#1090#1100', '#1082#1075'/'#1084'3'
      LabelPosition = lpLeft
      LabelSpacing = 10
      TabOrder = 1
      Text = '2000'
    end
    object leTimeRun1: TLabeledEdit
      Left = 352
      Top = 24
      Width = 121
      Height = 21
      EditLabel.Width = 16
      EditLabel.Height = 13
      EditLabel.Caption = 't, '#1089
      LabelPosition = lpLeft
      LabelSpacing = 10
      TabOrder = 2
      Text = '100'
    end
    object leTimeRun2: TLabeledEdit
      Left = 352
      Top = 51
      Width = 121
      Height = 21
      EditLabel.Width = 16
      EditLabel.Height = 13
      EditLabel.Caption = 't, '#1089
      LabelPosition = lpLeft
      LabelSpacing = 10
      TabOrder = 3
      Text = '100'
    end
    object bbStart1: TBitBtn
      Left = 488
      Top = 22
      Width = 75
      Height = 25
      Caption = #1057#1090#1072#1088#1090
      TabOrder = 4
      OnClick = bbStart1Click
    end
    object bbStop1: TBitBtn
      Left = 576
      Top = 22
      Width = 75
      Height = 25
      Caption = #1057#1090#1086#1087
      TabOrder = 5
      OnClick = bbStop1Click
    end
    object bbStart2: TBitBtn
      Left = 488
      Top = 49
      Width = 75
      Height = 25
      Caption = #1057#1090#1072#1088#1090
      TabOrder = 6
      OnClick = bbStart2Click
    end
    object bbStop2: TBitBtn
      Left = 576
      Top = 49
      Width = 75
      Height = 25
      Caption = #1057#1090#1086#1087
      TabOrder = 7
      OnClick = bbStop2Click
    end
    object leEverage1: TLabeledEdit
      Left = 728
      Top = 24
      Width = 121
      Height = 21
      EditLabel.Width = 42
      EditLabel.Height = 13
      EditLabel.Caption = #1089#1088#1077#1076#1085#1077#1077
      LabelPosition = lpLeft
      LabelSpacing = 10
      TabOrder = 8
    end
    object leEverage2: TLabeledEdit
      Left = 728
      Top = 51
      Width = 121
      Height = 21
      EditLabel.Width = 42
      EditLabel.Height = 13
      EditLabel.Caption = #1089#1088#1077#1076#1085#1077#1077
      LabelPosition = lpLeft
      LabelSpacing = 10
      TabOrder = 9
    end
    object Panel3: TPanel
      Left = 960
      Top = 15
      Width = 44
      Height = 168
      Align = alRight
      BevelOuter = bvNone
      TabOrder = 10
      object btnPanVisible: TBitBtn
        Left = 7
        Top = 122
        Width = 30
        Height = 43
        Caption = '->'
        TabOrder = 0
        OnClick = btnPanVisibleClick
      end
    end
    object BitBtn1: TBitBtn
      Left = 878
      Top = 23
      Width = 72
      Height = 132
      Caption = #1055#1088#1080#1084#1077#1085#1080#1090#1100
      TabOrder = 11
      OnClick = BitBtn1Click
    end
    object leEverage4: TLabeledEdit
      Left = 728
      Top = 105
      Width = 121
      Height = 21
      EditLabel.Width = 42
      EditLabel.Height = 13
      EditLabel.Caption = #1089#1088#1077#1076#1085#1077#1077
      LabelPosition = lpLeft
      LabelSpacing = 10
      TabOrder = 12
    end
    object bbStop4: TBitBtn
      Left = 576
      Top = 103
      Width = 75
      Height = 25
      Caption = #1057#1090#1086#1087
      TabOrder = 13
      OnClick = bbStop2Click
    end
    object bbStart4: TBitBtn
      Left = 488
      Top = 103
      Width = 75
      Height = 25
      Caption = #1057#1090#1072#1088#1090
      TabOrder = 14
      OnClick = bbStart4Click
    end
    object leTimeRun4: TLabeledEdit
      Left = 352
      Top = 105
      Width = 121
      Height = 21
      EditLabel.Width = 16
      EditLabel.Height = 13
      EditLabel.Caption = 't, '#1089
      LabelPosition = lpLeft
      LabelSpacing = 10
      TabOrder = 15
      Text = '100'
    end
    object leP4: TLabeledEdit
      Left = 184
      Top = 105
      Width = 121
      Height = 21
      EditLabel.Width = 88
      EditLabel.Height = 13
      EditLabel.Caption = #1055#1083#1086#1090#1085#1086#1089#1090#1100', '#1082#1075'/'#1084'3'
      LabelPosition = lpLeft
      LabelSpacing = 10
      TabOrder = 16
      Text = '4000'
    end
    object leEverage5: TLabeledEdit
      Left = 728
      Top = 132
      Width = 121
      Height = 21
      EditLabel.Width = 42
      EditLabel.Height = 13
      EditLabel.Caption = #1089#1088#1077#1076#1085#1077#1077
      LabelPosition = lpLeft
      LabelSpacing = 10
      TabOrder = 17
    end
    object bbStop5: TBitBtn
      Left = 576
      Top = 130
      Width = 75
      Height = 25
      Caption = #1057#1090#1086#1087
      TabOrder = 18
      OnClick = bbStop2Click
    end
    object bbStart5: TBitBtn
      Left = 488
      Top = 130
      Width = 75
      Height = 25
      Caption = #1057#1090#1072#1088#1090
      TabOrder = 19
      OnClick = bbStart5Click
    end
    object leTimeRun5: TLabeledEdit
      Left = 352
      Top = 132
      Width = 121
      Height = 21
      EditLabel.Width = 16
      EditLabel.Height = 13
      EditLabel.Caption = 't, '#1089
      LabelPosition = lpLeft
      LabelSpacing = 10
      TabOrder = 20
      Text = '100'
    end
    object leP5: TLabeledEdit
      Left = 184
      Top = 132
      Width = 121
      Height = 21
      EditLabel.Width = 88
      EditLabel.Height = 13
      EditLabel.Caption = #1055#1083#1086#1090#1085#1086#1089#1090#1100', '#1082#1075'/'#1084'3'
      LabelPosition = lpLeft
      LabelSpacing = 10
      TabOrder = 21
      Text = '5000'
    end
    object cb1: TCheckBox
      Left = 855
      Top = 28
      Width = 17
      Height = 17
      Checked = True
      State = cbChecked
      TabOrder = 22
    end
    object cb2: TCheckBox
      Left = 855
      Top = 55
      Width = 17
      Height = 17
      Checked = True
      State = cbChecked
      TabOrder = 23
    end
    object cb3: TCheckBox
      Left = 855
      Top = 82
      Width = 17
      Height = 17
      Checked = True
      State = cbChecked
      TabOrder = 24
    end
    object cb4: TCheckBox
      Left = 855
      Top = 109
      Width = 17
      Height = 17
      Checked = True
      State = cbChecked
      TabOrder = 25
    end
    object cb5: TCheckBox
      Left = 855
      Top = 134
      Width = 17
      Height = 17
      Checked = True
      State = cbChecked
      TabOrder = 26
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 185
    Width = 1006
    Height = 422
    Align = alClient
    TabOrder = 1
    object GroupBox4: TGroupBox
      Left = 800
      Top = 1
      Width = 205
      Height = 420
      Align = alRight
      Caption = #1052#1072#1089#1096#1090#1072#1073#1080#1088#1086#1074#1072#1085#1080#1077' '#1075#1088#1072#1092#1080#1082#1072
      TabOrder = 0
      object BitBtn4: TBitBtn
        Left = 2
        Top = 393
        Width = 201
        Height = 25
        Align = alBottom
        Caption = #1057#1073#1086#1088#1089' Zoom-'#1072
        TabOrder = 0
        OnClick = BitBtn4Click
      end
      object rgZoom: TRadioGroup
        Left = 6
        Top = 24
        Width = 196
        Height = 105
        Caption = ' '#1053#1072' '#1101#1082#1088#1072#1085': '
        Items.Strings = (
          #1042#1077#1089#1100' '#1076#1077#1085#1100
          #1055#1086#1089#1083#1077#1076#1085#1080#1081' '#1095#1072#1089
          #1055#1086#1083#1100#1079#1086#1074#1072#1090#1077#1083#1100)
        TabOrder = 1
        OnClick = rgZoomClick
      end
      object GroupBox5: TGroupBox
        Left = 6
        Top = 128
        Width = 196
        Height = 170
        Caption = #1052#1072#1089#1096#1090#1072#1073
        TabOrder = 2
        object label9: TLabel
          Left = 6
          Top = 157
          Width = 145
          Height = 13
          Caption = #1050#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090#1099' '#1082#1072#1083#1080#1073#1088#1086#1074#1082#1080':'
        end
        object cbAutoScaleX: TCheckBox
          Left = 16
          Top = 25
          Width = 128
          Height = 17
          Caption = #1040#1074#1090#1086#1084#1072#1089#1096#1090#1072#1073' '#1042#1088#1077#1084#1103
          TabOrder = 0
          OnClick = cbAutoScaleXClick
        end
        object cbAutoScaleY: TCheckBox
          Left = 16
          Top = 48
          Width = 128
          Height = 17
          Caption = #1040#1074#1090#1086#1084#1072#1089#1096#1090#1072#1073' '#1057#1095#1077#1090
          TabOrder = 1
          OnClick = cbAutoScaleYClick
        end
        object leYmin: TLabeledEdit
          Left = 11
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
          Left = 11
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
        object BitBtn2: TBitBtn
          Left = 106
          Top = 87
          Width = 82
          Height = 25
          Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100
          TabOrder = 4
          OnClick = BitBtn2Click
        end
        object BitBtn3: TBitBtn
          Left = 106
          Top = 129
          Width = 82
          Height = 25
          Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100
          TabOrder = 5
          OnClick = BitBtn3Click
        end
      end
      object Memo1: TMemo
        Left = 6
        Top = 304
        Width = 196
        Height = 85
        ScrollBars = ssVertical
        TabOrder = 3
      end
    end
    object ChartChetImp: TChartEx
      Left = 1
      Top = 1
      Width = 799
      Height = 420
      Legend.Visible = False
      Title.Font.Height = -16
      Title.Text.Strings = (
        #1048#1084#1087#1091#1083#1100#1089#1099)
      Title.Visible = False
      BottomAxis.Automatic = False
      BottomAxis.AutomaticMaximum = False
      BottomAxis.AutomaticMinimum = False
      BottomAxis.DateTimeFormat = 'h:MM:ss'
      BottomAxis.Grid.Color = clMedGray
      BottomAxis.Grid.SmallDots = True
      BottomAxis.Maximum = 24.000000000000000000
      BottomAxis.Title.Caption = #1042#1088#1077#1084#1103', '#1095':'#1084#1084':'#1089#1089
      BottomAxis.Title.Font.Height = -16
      LeftAxis.Grid.Color = clMedGray
      LeftAxis.Grid.SmallDots = True
      LeftAxis.Title.Caption = #1057#1095#1077#1090
      LeftAxis.Title.Font.Height = -16
      RightAxis.Automatic = False
      RightAxis.AutomaticMaximum = False
      RightAxis.AutomaticMinimum = False
      RightAxis.Maximum = 1520.000000000000000000
      RightAxis.Minimum = 1017.500000000000000000
      RightAxis.Visible = False
      TopAxis.Visible = False
      View3D = False
      View3DWalls = False
      Zoom.Pen.Color = clBlue
      Align = alClient
      BevelOuter = bvNone
      Color = clWhite
      TabOrder = 1
      Areas = <>
      Lines = <>
      LineTextFmt = '%.2f'
      ColorPaletteIndex = 13
      object Series1: TFastLineSeries
        Marks.Arrow.Visible = True
        Marks.Callout.Brush.Color = clBlack
        Marks.Callout.Arrow.Visible = True
        Marks.Visible = False
        SeriesColor = clRed
        VertAxis = aBothVertAxis
        DrawAllPointsStyle = daMinMax
        FastPen = True
        LinePen.Color = clRed
        TreatNulls = tnDontPaint
        XValues.DateTime = True
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 607
    Width = 1006
    Height = 69
    Align = alBottom
    TabOrder = 2
    object Label3: TLabel
      Left = 32
      Top = 32
      Width = 31
      Height = 13
      Caption = 'Label3'
      Visible = False
    end
    object Label4: TLabel
      Left = 256
      Top = 32
      Width = 31
      Height = 13
      Caption = 'Label4'
      Visible = False
    end
    object Panel4: TPanel
      Left = 603
      Top = 1
      Width = 402
      Height = 67
      Align = alRight
      BevelOuter = bvNone
      TabOrder = 0
      object bCancel: TButton
        Left = 32
        Top = 13
        Width = 162
        Height = 41
        Caption = #1054#1090#1084#1077#1085#1072
        TabOrder = 0
        OnClick = bCancelClick
      end
      object bOK: TButton
        Left = 216
        Top = 13
        Width = 162
        Height = 41
        Caption = 'OK'
        TabOrder = 1
      end
    end
  end
  object leEverage3: TLabeledEdit
    Left = 728
    Top = 78
    Width = 121
    Height = 21
    EditLabel.Width = 42
    EditLabel.Height = 13
    EditLabel.Caption = #1089#1088#1077#1076#1085#1077#1077
    LabelPosition = lpLeft
    LabelSpacing = 10
    TabOrder = 3
  end
  object bbStop3: TBitBtn
    Left = 576
    Top = 76
    Width = 75
    Height = 25
    Caption = #1057#1090#1086#1087
    TabOrder = 4
    OnClick = bbStop2Click
  end
  object bbStart3: TBitBtn
    Left = 488
    Top = 76
    Width = 75
    Height = 25
    Caption = #1057#1090#1072#1088#1090
    TabOrder = 5
    OnClick = bbStart3Click
  end
  object leTimeRun3: TLabeledEdit
    Left = 352
    Top = 78
    Width = 121
    Height = 21
    EditLabel.Width = 16
    EditLabel.Height = 13
    EditLabel.Caption = 't, '#1089
    LabelPosition = lpLeft
    LabelSpacing = 10
    TabOrder = 6
    Text = '100'
  end
  object leP3: TLabeledEdit
    Left = 184
    Top = 78
    Width = 121
    Height = 21
    EditLabel.Width = 88
    EditLabel.Height = 13
    EditLabel.Caption = #1055#1083#1086#1090#1085#1086#1089#1090#1100', '#1082#1075'/'#1084'3'
    LabelPosition = lpLeft
    LabelSpacing = 10
    TabOrder = 7
    Text = '3000'
  end
end
