object FramePlotnomer: TFramePlotnomer
  Left = 0
  Top = 0
  Width = 1055
  Height = 719
  TabOrder = 0
  object COM: TGroupBox
    Left = 0
    Top = 0
    Width = 1055
    Height = 67
    Align = alTop
    Caption = ' COM '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object ShapeCOM: TShape
      Left = 20
      Top = 24
      Width = 37
      Height = 33
      Brush.Color = clRed
      Shape = stCircle
    end
    object cbPorts: TComboBox
      Left = 76
      Top = 26
      Width = 145
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      Text = 'cbPorts'
      OnDropDown = cbPortsDropDown
    end
    object btnConnect: TButton
      Left = 307
      Top = 24
      Width = 90
      Height = 25
      Caption = #1055#1086#1076#1082#1083#1102#1095#1080#1090#1100
      Default = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = btnConnectClick
    end
    object btnDisconnect: TButton
      Left = 403
      Top = 24
      Width = 90
      Height = 25
      Caption = #1054#1090#1082#1083#1102#1095#1080#1090#1100
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = btnDisconnectClick
    end
    object Panel2: TPanel
      Left = 789
      Top = 18
      Width = 264
      Height = 47
      Align = alRight
      BevelOuter = bvNone
      TabOrder = 3
      object bbtnSetup: TBitBtn
        Left = 168
        Top = 6
        Width = 89
        Height = 25
        Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080
        Enabled = False
        TabOrder = 0
        OnClick = bbtnSetupClick
      end
      object bbtnCalibr: TBitBtn
        Left = 74
        Top = 6
        Width = 88
        Height = 25
        Caption = #1050#1072#1083#1080#1073#1088#1086#1074#1082#1072
        Enabled = False
        TabOrder = 1
        OnClick = bbtnCalibrClick
      end
    end
    object LabeledEdit1: TLabeledEdit
      Left = 259
      Top = 24
      Width = 33
      Height = 24
      EditLabel.Width = 22
      EditLabel.Height = 19
      EditLabel.Caption = 'ID '
      EditLabel.Font.Charset = DEFAULT_CHARSET
      EditLabel.Font.Color = clWindowText
      EditLabel.Font.Height = -16
      EditLabel.Font.Name = 'Tahoma'
      EditLabel.Font.Style = []
      EditLabel.ParentFont = False
      LabelPosition = lpLeft
      TabOrder = 4
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 700
    Width = 1055
    Height = 19
    Panels = <>
    SimplePanel = True
  end
  object GroupBox3: TGroupBox
    Left = 0
    Top = 67
    Width = 1055
    Height = 81
    Align = alTop
    TabOrder = 2
    object ShapeRun: TShape
      Left = 20
      Top = 15
      Width = 37
      Height = 47
      Brush.Color = clRed
      Shape = stCircle
    end
    object ShapeHi: TShape
      Left = 231
      Top = 14
      Width = 22
      Height = 19
      Shape = stCircle
    end
    object ShapeLow: TShape
      Left = 231
      Top = 47
      Width = 22
      Height = 19
      Shape = stCircle
    end
    object Label4: TLabel
      Left = 259
      Top = 16
      Width = 82
      Height = 13
      Caption = #1042#1077#1088#1093#1085#1080#1081' '#1087#1088#1077#1076#1077#1083
    end
    object Label5: TLabel
      Left = 259
      Top = 48
      Width = 79
      Height = 13
      Caption = #1053#1080#1078#1085#1080#1081' '#1087#1088#1077#1076#1077#1083
    end
    object btnStart: TBitBtn
      Left = 76
      Top = 6
      Width = 145
      Height = 33
      Caption = #1057#1090#1072#1088#1090' '#1089#1073#1086#1088#1072' '#1076#1072#1085#1085#1099#1093
      Enabled = False
      TabOrder = 0
      OnClick = btnStartClick
    end
    object btnStop: TBitBtn
      Left = 76
      Top = 42
      Width = 145
      Height = 33
      Caption = #1057#1090#1086#1087' '#1089#1073#1086#1088#1072' '#1076#1072#1085#1085#1099#1093
      Enabled = False
      TabOrder = 1
      OnClick = btnStopClick
    end
    object Panel3: TPanel
      Left = 665
      Top = 15
      Width = 388
      Height = 64
      Align = alRight
      BevelOuter = bvNone
      TabOrder = 2
      object leTime: TLabeledEdit
        Left = 17
        Top = 32
        Width = 121
        Height = 21
        EditLabel.Width = 78
        EditLabel.Height = 13
        EditLabel.Caption = #1058#1077#1082#1091#1097#1077#1077' '#1074#1088#1077#1084#1103
        ReadOnly = True
        TabOrder = 0
      end
      object leFileName: TLabeledEdit
        Left = 150
        Top = 32
        Width = 196
        Height = 21
        EditLabel.Width = 74
        EditLabel.Height = 13
        EditLabel.Caption = #1058#1077#1082#1091#1097#1080#1081' '#1092#1072#1081#1083
        ReadOnly = True
        TabOrder = 1
      end
      object BitBtn1: TBitBtn
        Left = 227
        Top = 1
        Width = 119
        Height = 25
        Caption = #1057#1086#1079#1076#1072#1090#1100' '#1085#1086#1074#1099#1081' '#1092#1072#1081#1083
        TabOrder = 2
        OnClick = BitBtn1Click
      end
      object btnPanVisible: TBitBtn
        Left = 352
        Top = -1
        Width = 30
        Height = 55
        Caption = '->'
        TabOrder = 3
        OnClick = btnPanVisibleClick
      end
    end
    object lePlotn: TLabeledEdit
      Left = 357
      Top = 27
      Width = 173
      Height = 40
      Color = clTeal
      EditLabel.Width = 146
      EditLabel.Height = 19
      EditLabel.Caption = #1055#1083#1086#1090#1085#1086#1089#1090#1100', '#1082#1075'/'#1084'3'
      EditLabel.Font.Charset = DEFAULT_CHARSET
      EditLabel.Font.Color = clBlack
      EditLabel.Font.Height = -16
      EditLabel.Font.Name = 'MS Shell Dlg 2'
      EditLabel.Font.Style = [fsBold]
      EditLabel.ParentFont = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clYellow
      Font.Height = -27
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
      Text = '000000'
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 148
    Width = 1055
    Height = 552
    Align = alClient
    TabOrder = 3
    object GroupBox4: TGroupBox
      Left = 885
      Top = 1
      Width = 169
      Height = 550
      Align = alRight
      Caption = #1052#1072#1089#1096#1090#1072#1073#1080#1088#1086#1074#1072#1085#1080#1077' '#1075#1088#1072#1092#1080#1082#1072
      TabOrder = 0
      object BitBtn4: TBitBtn
        Left = 2
        Top = 523
        Width = 165
        Height = 25
        Align = alBottom
        Caption = #1057#1073#1086#1088#1089' Zoom-'#1072
        TabOrder = 0
        OnClick = BitBtn4Click
      end
      object rgZoom: TRadioGroup
        Left = 6
        Top = 24
        Width = 155
        Height = 97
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
        Top = 125
        Width = 155
        Height = 105
        Caption = #1052#1072#1089#1096#1090#1072#1073
        TabOrder = 2
        object cbAutoScaleX: TCheckBox
          Left = 58
          Top = 0
          Width = 128
          Height = 17
          Caption = #1040#1074#1090#1086#1084#1072#1089#1096#1090#1072#1073' '#1042#1088#1077#1084#1103
          TabOrder = 0
          Visible = False
          OnClick = cbAutoScaleXClick
        end
        object cbAutoScaleY: TCheckBox
          Left = 82
          Top = 0
          Width = 141
          Height = 17
          Caption = #1040#1074#1090#1086#1084#1072#1089#1096#1090#1072#1073' '#1055#1083#1086#1090#1085#1086#1089#1090#1100
          TabOrder = 1
          Visible = False
          OnClick = cbAutoScaleYClick
        end
        object leYmin: TLabeledEdit
          Left = 5
          Top = 81
          Width = 76
          Height = 21
          EditLabel.Width = 99
          EditLabel.Height = 13
          EditLabel.Caption = #1055#1083#1086#1090#1085#1086#1089#1090#1100' '#1084#1080#1085#1080#1084#1091#1084
          TabOrder = 2
          Text = '0'
          OnEnter = leYminEnter
          OnExit = leYminExit
        end
        object leYmax: TLabeledEdit
          Left = 5
          Top = 35
          Width = 76
          Height = 21
          EditLabel.Width = 104
          EditLabel.Height = 13
          EditLabel.Caption = #1055#1083#1086#1090#1085#1086#1089#1090#1100' '#1084#1072#1082#1089#1080#1084#1091#1084
          TabOrder = 3
          Text = '100000'
          OnEnter = leYmaxEnter
          OnExit = leYmaxExit
        end
        object BitBtn2: TBitBtn
          Left = 87
          Top = 31
          Width = 65
          Height = 25
          Caption = #1055#1088#1080#1084#1077#1085#1080#1090#1100
          TabOrder = 4
          OnClick = BitBtn2Click
        end
        object BitBtn3: TBitBtn
          Left = 87
          Top = 77
          Width = 65
          Height = 25
          Caption = #1055#1088#1080#1084#1077#1085#1080#1090#1100
          TabOrder = 5
          OnClick = BitBtn3Click
        end
      end
      object leRepaint: TLabeledEdit
        Left = 5
        Top = 288
        Width = 89
        Height = 21
        EditLabel.Width = 129
        EditLabel.Height = 13
        EditLabel.Caption = #1042#1088#1077#1084#1103' '#1086#1073#1085#1086#1074#1083#1077#1085#1080#1103', '#1089#1077#1082'    '
        TabOrder = 3
        Text = '1,0'
        OnChange = leRepaintChange
        OnEnter = leRepaintEnter
        OnExit = leRepaintExit
      end
      object btnOkRepaint: TBitBtn
        Left = 96
        Top = 285
        Width = 70
        Height = 25
        Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100
        TabOrder = 4
        OnClick = btnOkRepaintClick
      end
      object Panel4: TPanel
        Left = 2
        Top = 466
        Width = 165
        Height = 57
        Align = alBottom
        TabOrder = 5
        Visible = False
        object Label6: TLabel
          Left = 11
          Top = 16
          Width = 153
          Height = 26
          Caption = #1050#1072#1083#1080#1073#1088#1086#1074#1086#1095#1085#1099#1081' '#1082#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090' k = 1'
          WordWrap = True
        end
      end
      object GroupBox6: TGroupBox
        Left = 2
        Top = 392
        Width = 165
        Height = 74
        Align = alBottom
        Caption = ' '#1052#1072#1089#1082#1072' '#1092#1072#1081#1083#1072' '
        TabOrder = 6
        object Label8: TLabel
          Left = 24
          Top = 21
          Width = 28
          Height = 13
          Caption = 'data_'
        end
        object Button1: TButton
          Left = 24
          Top = 40
          Width = 113
          Height = 25
          Caption = #1057#1084#1077#1085#1080#1090#1100
          TabOrder = 0
          OnClick = Button1Click
        end
      end
      object leSchet: TLabeledEdit
        Left = 5
        Top = 246
        Width = 89
        Height = 22
        EditLabel.Width = 25
        EditLabel.Height = 13
        EditLabel.Caption = #1057#1095#1077#1090
        EditLabel.Font.Charset = DEFAULT_CHARSET
        EditLabel.Font.Color = clBlack
        EditLabel.Font.Height = -11
        EditLabel.Font.Name = 'MS Shell Dlg 2'
        EditLabel.Font.Style = []
        EditLabel.ParentFont = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        ReadOnly = True
        TabOrder = 7
        Text = '000000'
      end
      object Memo1: TMemo
        Left = 6
        Top = 315
        Width = 185
        Height = 78
        Lines.Strings = (
          'Memo1')
        ScrollBars = ssBoth
        TabOrder = 8
        Visible = False
      end
    end
    object ChartChetImp: TChartEx
      Left = 1
      Top = 1
      Width = 884
      Height = 550
      Legend.Visible = False
      Title.Font.Height = -16
      Title.Text.Strings = (
        #1055#1083#1086#1090#1085#1086#1089#1090#1100)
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
      LeftAxis.Automatic = False
      LeftAxis.AutomaticMaximum = False
      LeftAxis.AutomaticMinimum = False
      LeftAxis.Grid.Color = clMedGray
      LeftAxis.Grid.SmallDots = True
      LeftAxis.LabelsSize = 50
      LeftAxis.Maximum = 100000.000000000000000000
      LeftAxis.Title.Caption = #1055#1083#1086#1090#1085#1086#1089#1090#1100
      LeftAxis.Title.Font.Height = -16
      LeftAxis.TitleSize = 1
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
      object GroupBox2: TGroupBox
        Left = 0
        Top = 474
        Width = 884
        Height = 76
        Align = alBottom
        TabOrder = 0
        Visible = False
        object Label7: TLabel
          Left = 664
          Top = 16
          Width = 31
          Height = 13
          Caption = 'Label7'
          Visible = False
        end
        object GroupBox1: TGroupBox
          Left = 12
          Top = 3
          Width = 429
          Height = 157
          Caption = ' '#1053#1072#1089#1090#1088#1086#1081#1082#1080': '
          TabOrder = 0
          Visible = False
          object Label1: TLabel
            Left = 17
            Top = 126
            Width = 112
            Height = 13
            Caption = #1052#1072#1089#1082#1072' '#1092#1072#1081#1083#1072' '#1076#1072#1085#1085#1099#1093':'
          end
          object lFN: TLabel
            Left = 163
            Top = 126
            Width = 28
            Height = 13
            Caption = 'data_'
          end
          object Label2: TLabel
            Left = 64
            Top = 98
            Width = 84
            Height = 13
            Caption = #1042#1099#1087#1086#1083#1085#1077#1085#1086', '#1089#1077#1082':'
          end
          object Label3: TLabel
            Left = 344
            Top = 98
            Width = 3
            Height = 13
          end
          object leTimeRun: TLabeledEdit
            Left = 161
            Top = 16
            Width = 120
            Height = 21
            EditLabel.Width = 137
            EditLabel.Height = 13
            EditLabel.Caption = #1042#1088#1077#1084#1103' '#1089#1073#1086#1088#1072' '#1076#1072#1085#1085#1099#1093', '#1089#1077#1082'   '
            LabelPosition = lpLeft
            TabOrder = 0
            Text = '100'
            Visible = False
            OnChange = leTimeRunChange
            OnEnter = leTimeRunEnter
            OnExit = leTimeRunExit
          end
          object btnOkTimeRun: TBitBtn
            Left = 287
            Top = 16
            Width = 41
            Height = 25
            Caption = 'Ok'
            TabOrder = 1
            Visible = False
            OnClick = btnOkTimeRunClick
          end
          object PrBarRun: TProgressBar
            Left = 160
            Top = 98
            Width = 169
            Height = 17
            TabOrder = 2
          end
          object cbContinios: TCheckBox
            Left = 336
            Top = 20
            Width = 97
            Height = 17
            Caption = #1053#1077#1087#1088#1077#1088#1099#1074#1085#1086
            Checked = True
            State = cbChecked
            TabOrder = 3
            Visible = False
            OnClick = cbContiniosClick
          end
        end
      end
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
        LinePen.Width = 3
        TreatNulls = tnDontPaint
        XValues.DateTime = True
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
      end
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 584
    Top = 16
    object SHowHidememo1: TMenuItem
      Caption = 'Show/Hide memo'
      Visible = False
      OnClick = ShowHideMemo1Click
    end
    object ShowhideGraf1: TMenuItem
      Caption = 'Show/Hide Graf'
      Visible = False
    end
  end
  object TimerNow: TTimer
    OnTimer = TimerNowTimer
    Left = 592
    Top = 112
  end
  object TimerStart: TTimer
    Enabled = False
    Interval = 100
    OnTimer = TimerStartTimer
    Left = 376
    Top = 216
  end
end
