object FormSetup: TFormSetup
  Left = 0
  Top = 0
  Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080
  ClientHeight = 745
  ClientWidth = 878
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poMainFormCenter
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 726
    Width = 878
    Height = 19
    Panels = <>
    SimplePanel = True
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 878
    Height = 425
    Align = alTop
    TabOrder = 1
    object Label7: TLabel
      Left = 460
      Top = 364
      Width = 114
      Height = 13
      Caption = #1055#1086#1087#1088#1072#1074#1082#1072' '#1082' '#1087#1083#1086#1090#1085#1086#1089#1090#1080
    end
    object GroupBox1: TGroupBox
      Left = 20
      Top = 8
      Width = 409
      Height = 153
      Caption = ' '#1062#1040#1055' '
      TabOrder = 0
      object lePorog: TLabeledEdit
        Left = 104
        Top = 32
        Width = 121
        Height = 21
        EditLabel.Width = 39
        EditLabel.Height = 13
        EditLabel.Caption = #1055#1086#1088#1086#1075'   '
        LabelPosition = lpLeft
        TabOrder = 0
        Text = '10,12'
        OnChange = lePorogChange
        OnEnter = lePorogEnter
        OnExit = lePorogExit
      end
      object leGain: TLabeledEdit
        Left = 104
        Top = 69
        Width = 121
        Height = 21
        EditLabel.Width = 57
        EditLabel.Height = 13
        EditLabel.Caption = #1059#1089#1080#1083#1077#1085#1080#1077'   '
        LabelPosition = lpLeft
        TabOrder = 1
        Text = '100'
        OnChange = leGainChange
        OnEnter = leGainEnter
        OnExit = leGainExit
      end
      object leUSiPM: TLabeledEdit
        Left = 104
        Top = 112
        Width = 121
        Height = 21
        EditLabel.Width = 56
        EditLabel.Height = 13
        EditLabel.Caption = 'U '#1085#1072' SiPM   '
        LabelPosition = lpLeft
        TabOrder = 2
        Text = '0'
        OnChange = leUSiPMChange
        OnEnter = leUSiPMEnter
        OnExit = leUSiPMExit
      end
      object btnSetPorog: TBitBtn
        Left = 231
        Top = 30
        Width = 82
        Height = 25
        Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100
        TabOrder = 3
        OnClick = btnSetPorogClick
      end
      object btnSetGain: TBitBtn
        Left = 231
        Top = 69
        Width = 82
        Height = 25
        Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100
        TabOrder = 4
        OnClick = btnSetGainClick
      end
      object btnSetUSiPM: TBitBtn
        Left = 231
        Top = 110
        Width = 82
        Height = 25
        Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100
        TabOrder = 5
        OnClick = btnSetUSiPMClick
      end
      object btnGetPorog: TButton
        Left = 319
        Top = 30
        Width = 65
        Height = 25
        Caption = #1057#1095#1080#1090#1072#1090#1100
        TabOrder = 6
        OnClick = btnGetPorogClick
      end
      object btnGetGain: TButton
        Left = 319
        Top = 69
        Width = 65
        Height = 25
        Caption = #1057#1095#1080#1090#1072#1090#1100
        TabOrder = 7
        OnClick = btnGetGainClick
      end
      object btnGetUSiPM: TButton
        Left = 319
        Top = 110
        Width = 65
        Height = 25
        Caption = #1057#1095#1080#1090#1072#1090#1100
        TabOrder = 8
        OnClick = btnGetUSiPMClick
      end
    end
    object MemoRecv: TMemo
      Left = 855
      Top = 404
      Width = 409
      Height = 64
      Lines.Strings = (
        'MemoRecv')
      TabOrder = 1
      Visible = False
    end
    object cbShowMemo: TCheckBox
      Left = 855
      Top = 426
      Width = 97
      Height = 17
      Caption = 'cbShowMemo'
      TabOrder = 2
      Visible = False
    end
    object GroupBox2: TGroupBox
      Left = 20
      Top = 167
      Width = 409
      Height = 105
      Caption = ' '#1055#1086#1088#1090' B1 '
      TabOrder = 3
      object Label1: TLabel
        Left = 34
        Top = 32
        Width = 70
        Height = 13
        Caption = #1053#1072#1087#1088#1103#1078#1077#1085#1080#1077': '
      end
      object Label2: TLabel
        Left = 34
        Top = 72
        Width = 155
        Height = 13
        Caption = #1042#1099#1073#1086#1088' '#1085#1072#1087#1088#1103#1078#1077#1085#1080#1103':            0 V '
      end
      object Label3: TLabel
        Left = 319
        Top = 72
        Width = 28
        Height = 13
        Caption = '3,3 V '
      end
      object Panel1: TPanel
        Left = 160
        Top = 25
        Width = 201
        Height = 25
        BevelOuter = bvLowered
        Caption = '3,3 V'
        Color = clGradientActiveCaption
        ParentBackground = False
        TabOrder = 0
      end
      object btnChoseU33: TButton
        Left = 202
        Top = 64
        Width = 103
        Height = 25
        Caption = '--->'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = '@Malgun Gothic'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = btnChoseU33Click
      end
    end
    object btnSetAll: TBitBtn
      Left = 20
      Top = 393
      Width = 193
      Height = 25
      Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100' '#1074#1089#1077' '#1087#1072#1088#1072#1084#1077#1090#1088#1099
      TabOrder = 4
      OnClick = btnSetAllClick
    end
    object btnGetAll: TBitBtn
      Left = 236
      Top = 393
      Width = 193
      Height = 25
      Caption = #1055#1088#1086#1095#1080#1090#1072#1090#1100' '#1074#1089#1077' '#1087#1072#1088#1072#1084#1077#1090#1088#1099
      TabOrder = 5
      OnClick = btnGetAllClick
    end
    object GroupBox3: TGroupBox
      Left = 20
      Top = 278
      Width = 409
      Height = 105
      Caption = ' '#1055#1077#1088#1080#1086#1076#1099' '#1080#1079#1084#1077#1088#1077#1085#1080#1103' '
      TabOrder = 6
      object leTChetImp: TLabeledEdit
        Left = 160
        Top = 32
        Width = 81
        Height = 21
        EditLabel.Width = 151
        EditLabel.Height = 13
        EditLabel.Caption = #1057#1095#1077#1090#1095#1080#1082#1072' '#1080#1084#1087#1091#1083#1100#1089#1086#1074', '#1084#1089#1077#1082':    '
        LabelPosition = lpLeft
        TabOrder = 0
        Text = '1001'
        OnChange = leTChetImpChange
        OnEnter = leTChetImpEnter
        OnExit = leTChetImpExit
      end
      object leTTemp: TLabeledEdit
        Left = 160
        Top = 59
        Width = 81
        Height = 21
        EditLabel.Width = 114
        EditLabel.Height = 13
        EditLabel.Caption = #1058#1077#1084#1087#1077#1088#1072#1090#1091#1088#1099', '#1084#1089#1077#1082':    '
        LabelPosition = lpLeft
        TabOrder = 1
        Text = '1000'
        OnChange = leTTempChange
        OnEnter = leTTempEnter
        OnExit = leTTempExit
      end
      object btnSetTChetImp: TButton
        Left = 247
        Top = 28
        Width = 82
        Height = 25
        Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100
        TabOrder = 2
        OnClick = btnSetTChetImpClick
      end
      object btnGetTChetImp: TButton
        Left = 335
        Top = 28
        Width = 64
        Height = 25
        Caption = #1057#1095#1080#1090#1072#1090#1100
        TabOrder = 3
        OnClick = btnGetTChetImpClick
      end
      object btnSetTTemp: TButton
        Left = 247
        Top = 59
        Width = 82
        Height = 25
        Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100
        TabOrder = 4
        OnClick = btnSetTTempClick
      end
      object btnGetTTemp: TButton
        Left = 335
        Top = 59
        Width = 65
        Height = 25
        Caption = #1057#1095#1080#1090#1072#1090#1100
        TabOrder = 5
        OnClick = btnGetTTempClick
      end
    end
    object GroupBox4: TGroupBox
      Left = 452
      Top = 8
      Width = 409
      Height = 153
      Caption = ' '#1050#1086#1083#1080#1095#1077#1089#1090#1074#1086' '#1101#1083#1077#1084#1077#1085#1090#1086#1074' '#1076#1083#1103' '#1091#1089#1088#1077#1076#1085#1077#1085#1080#1103' '
      TabOrder = 7
      object leSrADC: TLabeledEdit
        Left = 104
        Top = 32
        Width = 121
        Height = 21
        EditLabel.Width = 31
        EditLabel.Height = 13
        EditLabel.Caption = #1040#1062#1055'   '
        LabelPosition = lpLeft
        TabOrder = 0
        Text = '10'
        OnChange = leSrADCChange
        OnEnter = leSrADCEnter
        OnExit = leSrADCExit
      end
      object leSrTemp: TLabeledEdit
        Left = 104
        Top = 69
        Width = 121
        Height = 21
        EditLabel.Width = 77
        EditLabel.Height = 13
        EditLabel.Caption = #1058#1077#1084#1087#1077#1088#1072#1090#1091#1088#1099'   '
        LabelPosition = lpLeft
        TabOrder = 1
        Text = '10'
        OnChange = leSrTempChange
        OnEnter = leSrTempEnter
        OnExit = leSrTempExit
      end
      object leSrChetImp: TLabeledEdit
        Left = 104
        Top = 112
        Width = 121
        Height = 21
        EditLabel.Width = 58
        EditLabel.Height = 13
        EditLabel.Caption = #1057#1095#1077#1090#1095#1080#1082#1072'   '
        LabelPosition = lpLeft
        TabOrder = 2
        Text = '10'
        OnChange = leSrChetImpChange
        OnEnter = leSrChetImpEnter
        OnExit = leSrChetImpExit
      end
      object btnSetSrADC: TBitBtn
        Left = 239
        Top = 30
        Width = 82
        Height = 25
        Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100
        TabOrder = 3
        OnClick = btnSetSrADCClick
      end
      object btnGetSrADC: TBitBtn
        Left = 327
        Top = 30
        Width = 65
        Height = 25
        Caption = #1057#1095#1080#1090#1072#1090#1100
        TabOrder = 4
        OnClick = btnGetSrADCClick
      end
      object btnSetSrTemp: TBitBtn
        Left = 239
        Top = 69
        Width = 82
        Height = 25
        Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100
        TabOrder = 5
        OnClick = btnSetSrTempClick
      end
      object btnGetSrTemp: TBitBtn
        Left = 327
        Top = 69
        Width = 65
        Height = 25
        Caption = #1057#1095#1080#1090#1072#1090#1100
        TabOrder = 6
        OnClick = btnGetSrTempClick
      end
      object btnSetSrChetImp: TBitBtn
        Left = 239
        Top = 110
        Width = 82
        Height = 25
        Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100
        TabOrder = 7
        OnClick = btnSetSrChetImpClick
      end
      object btnGetSrChetImp: TBitBtn
        Left = 327
        Top = 110
        Width = 65
        Height = 25
        Caption = #1057#1095#1080#1090#1072#1090#1100
        TabOrder = 8
        OnClick = btnGetSrChetImpClick
      end
    end
    object GroupBox5: TGroupBox
      Left = 452
      Top = 167
      Width = 409
      Height = 105
      Caption = '  '#1058#1077#1088#1084#1086#1082#1086#1085#1087#1077#1085#1089#1072#1094#1080#1103' '
      TabOrder = 8
      object leKTermo: TLabeledEdit
        Left = 104
        Top = 32
        Width = 121
        Height = 21
        EditLabel.Width = 79
        EditLabel.Height = 13
        EditLabel.Caption = #1050#1086#1101#1092#1092#1080#1094#1080#1077#1085#1090'   '
        LabelPosition = lpLeft
        TabOrder = 0
        Text = '1,0'
        OnChange = leKTermoChange
        OnEnter = leKTermoEnter
        OnExit = leKTermoExit
      end
      object leUSmeTermo: TLabeledEdit
        Left = 104
        Top = 67
        Width = 121
        Height = 21
        EditLabel.Width = 61
        EditLabel.Height = 13
        EditLabel.Caption = #1057#1084#1077#1097#1077#1085#1080#1077'   '
        LabelPosition = lpLeft
        TabOrder = 1
        Text = '1,0'
        OnChange = leUSmeTermoChange
        OnEnter = leUSmeTermoEnter
        OnExit = leUSmeTermoExit
      end
      object btnSetKTermo: TBitBtn
        Left = 239
        Top = 32
        Width = 82
        Height = 25
        Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100
        TabOrder = 2
        OnClick = btnSetKTermoClick
      end
      object btnSetUSmeTermo: TBitBtn
        Left = 239
        Top = 63
        Width = 82
        Height = 25
        Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100
        TabOrder = 3
        OnClick = btnSetUSmeTermoClick
      end
      object btnGetKTermo: TBitBtn
        Left = 327
        Top = 32
        Width = 65
        Height = 25
        Caption = #1057#1095#1080#1090#1072#1090#1100
        TabOrder = 4
        OnClick = btnGetKTermoClick
      end
      object btnGetUSmeTermo: TBitBtn
        Left = 327
        Top = 63
        Width = 65
        Height = 25
        Caption = #1057#1095#1080#1090#1072#1090#1100
        TabOrder = 5
        OnClick = btnGetUSmeTermoClick
      end
    end
    object PanelLabel: TPanel
      Left = 232
      Top = 159
      Width = 497
      Height = 65
      Caption = #1048#1076#1105#1090' '#1091#1089#1090#1072#1085#1086#1074#1082#1072' '#1087#1072#1088#1072#1084#1077#1090#1088#1086#1074' '#1074' '#1087#1088#1080#1073#1086#1088'..'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      Visible = False
    end
    object Gb_Limist: TGroupBox
      Left = 452
      Top = 278
      Width = 413
      Height = 76
      Caption = ' '#1055#1088#1077#1076#1077#1083#1099' '
      TabOrder = 10
      object leHiLimit: TLabeledEdit
        Left = 104
        Top = 18
        Width = 121
        Height = 21
        EditLabel.Width = 85
        EditLabel.Height = 13
        EditLabel.Caption = #1042#1077#1088#1093#1085#1080#1081' '#1087#1088#1077#1076#1077#1083' '
        LabelPosition = lpLeft
        TabOrder = 0
        Text = '0'
        OnChange = leHiLimitChange
        OnEnter = leHiLimitEnter
        OnExit = leHiLimitExit
      end
      object leLowLimit: TLabeledEdit
        Left = 104
        Top = 45
        Width = 121
        Height = 21
        EditLabel.Width = 85
        EditLabel.Height = 13
        EditLabel.Caption = #1053#1080#1078#1085#1080#1081'  '#1087#1088#1077#1076#1077#1083' '
        LabelPosition = lpLeft
        TabOrder = 1
        Text = '0'
        OnChange = leLowLimitChange
        OnEnter = leLowLimitEnter
        OnExit = leLowLimitExit
      end
      object btnSetLimit: TBitBtn
        Left = 240
        Top = 27
        Width = 82
        Height = 25
        Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100
        TabOrder = 2
        OnClick = btnSetLimitClick
      end
    end
    object Edit1: TEdit
      Left = 580
      Top = 360
      Width = 97
      Height = 21
      TabOrder = 11
      Text = '100,1'
      OnChange = Edit1Change
    end
    object BitBtn5: TBitBtn
      Left = 692
      Top = 360
      Width = 90
      Height = 25
      Caption = #1055#1088#1080#1084#1077#1085#1080#1090#1100
      TabOrder = 12
      OnClick = BitBtn5Click
    end
    object BitBtn6: TBitBtn
      Left = 452
      Top = 393
      Width = 225
      Height = 25
      Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100'  '#1087#1072#1088#1072#1084#1077#1090#1088#1099' '#1080#1079' '#1080#1085#1080'-'#1092#1072#1081#1083#1072
      TabOrder = 13
      OnClick = BitBtn6Click
    end
    object BitBtn7: TBitBtn
      Left = 683
      Top = 393
      Width = 185
      Height = 25
      Caption = #1057#1086#1093#1088#1072#1085#1080#1090#1100' '#1087#1072#1088#1072#1084#1077#1090#1088#1099' '#1074' '#1080#1085#1080'-'#1092#1072#1081#1083
      TabOrder = 14
      OnClick = BitBtn7Click
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 425
    Width = 878
    Height = 301
    Align = alClient
    TabOrder = 2
    object Panel4: TPanel
      Left = 701
      Top = 1
      Width = 176
      Height = 299
      Align = alRight
      TabOrder = 0
      object Label4: TLabel
        Left = 6
        Top = 5
        Width = 76
        Height = 13
        Caption = #1055#1086#1082#1072#1079#1099#1074#1072#1090#1100':'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 21
        Top = 280
        Width = 29
        Height = 13
        Caption = #1040#1074#1090#1086':'
      end
      object Label6: TLabel
        Left = 168
        Top = 8
        Width = 33
        Height = 13
        Caption = #1055#1086#1079',%'
        Visible = False
      end
      object cbTempOn: TCheckBox
        Left = 16
        Top = 28
        Width = 89
        Height = 17
        Caption = #1058#1077#1084#1087
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = cbTempOnClick
      end
      object cbADCon: TCheckBox
        Left = 16
        Top = 57
        Width = 81
        Height = 17
        Caption = #1040#1062#1055
        Checked = True
        State = cbChecked
        TabOrder = 1
        OnClick = cbADConClick
      end
      object cbSchetOn: TCheckBox
        Left = 16
        Top = 88
        Width = 89
        Height = 17
        Caption = #1057#1095#1105#1090
        Checked = True
        State = cbChecked
        TabOrder = 2
        OnClick = cbSchetOnClick
      end
      object leYmax: TLabeledEdit
        Left = 16
        Top = 210
        Width = 89
        Height = 21
        EditLabel.Width = 82
        EditLabel.Height = 13
        EditLabel.Caption = 'Y '#1089#1095#1105#1090' '#1084#1072#1082#1089#1080#1084#1091#1084
        TabOrder = 3
        Text = '100000'
        OnEnter = leYmaxEnter
        OnExit = leYmaxExit
      end
      object leYmin: TLabeledEdit
        Left = 16
        Top = 253
        Width = 89
        Height = 21
        EditLabel.Width = 77
        EditLabel.Height = 13
        EditLabel.Caption = 'Y '#1089#1095#1105#1090' '#1084#1080#1085#1080#1084#1091#1084
        TabOrder = 4
        Text = '0'
        OnEnter = leYminEnter
        OnExit = leYminExit
      end
      object BitBtn2: TBitBtn
        Left = 111
        Top = 207
        Width = 33
        Height = 25
        Caption = 'Set'
        TabOrder = 5
        OnClick = BitBtn2Click
      end
      object BitBtn3: TBitBtn
        Left = 111
        Top = 250
        Width = 33
        Height = 25
        Caption = 'Set'
        TabOrder = 6
        OnClick = BitBtn3Click
      end
      object cbYAutosc: TCheckBox
        Left = 56
        Top = 278
        Width = 49
        Height = 17
        Caption = #1089#1095#1105#1090
        TabOrder = 7
        OnClick = cbYAutoscClick
      end
      object edTemp: TEdit
        Left = 105
        Top = 24
        Width = 58
        Height = 24
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 8
      end
      object edADC: TEdit
        Left = 105
        Top = 56
        Width = 58
        Height = 24
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 9
      end
      object edCh: TEdit
        Left = 105
        Top = 88
        Width = 58
        Height = 24
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 10
      end
      object ColorBoxTemp: TColorBox
        Left = 58
        Top = 26
        Width = 41
        Height = 22
        Selected = clLime
        TabOrder = 11
        OnChange = ColorBoxTempChange
      end
      object ColorBoxADC: TColorBox
        Left = 58
        Top = 54
        Width = 41
        Height = 22
        Selected = clRed
        TabOrder = 12
        OnChange = ColorBoxADCChange
      end
      object ColorBoxSchet: TColorBox
        Left = 58
        Top = 86
        Width = 41
        Height = 22
        Selected = clHotLight
        TabOrder = 13
        OnChange = ColorBoxSchetChange
      end
      object leADCMax: TLabeledEdit
        Left = 16
        Top = 126
        Width = 89
        Height = 21
        EditLabel.Width = 81
        EditLabel.Height = 13
        EditLabel.Caption = 'Y '#1040#1062#1055' '#1084#1072#1082#1089#1080#1084#1091#1084
        TabOrder = 14
        Text = '100'
        OnEnter = leADCMaxEnter
        OnExit = leADCMaxExit
      end
      object BitBtn1: TBitBtn
        Left = 111
        Top = 123
        Width = 33
        Height = 25
        Caption = 'Set'
        TabOrder = 15
        OnClick = BitBtn1Click
      end
      object BitBtn4: TBitBtn
        Left = 111
        Top = 166
        Width = 33
        Height = 25
        Caption = 'Set'
        TabOrder = 16
        OnClick = BitBtn4Click
      end
      object leADCmin: TLabeledEdit
        Left = 16
        Top = 169
        Width = 89
        Height = 21
        EditLabel.Width = 76
        EditLabel.Height = 13
        EditLabel.Caption = 'Y '#1040#1062#1055' '#1084#1080#1085#1080#1084#1091#1084
        TabOrder = 17
        Text = '0'
        OnEnter = leADCminEnter
        OnExit = leADCminExit
      end
      object cbYAutosc1: TCheckBox
        Left = 111
        Top = 278
        Width = 49
        Height = 17
        Caption = #1040#1062#1055
        TabOrder = 18
        OnClick = cbYAutosc1Click
      end
      object edPosAxisTemp: TEdit
        Left = 169
        Top = 27
        Width = 35
        Height = 21
        BiDiMode = bdLeftToRight
        ParentBiDiMode = False
        TabOrder = 19
        Text = '5'
        Visible = False
        OnChange = edPosAxisTempChange
      end
      object edPosAxisADC: TEdit
        Left = 169
        Top = 54
        Width = 35
        Height = 21
        BiDiMode = bdLeftToRight
        ParentBiDiMode = False
        TabOrder = 20
        Text = '10'
        Visible = False
        OnChange = edPosAxisADCChange
      end
    end
    object ChartTempN: TChartEx
      Left = 1
      Top = 1
      Width = 700
      Height = 299
      Legend.Visible = False
      Title.Text.Strings = (
        #1058#1077#1084#1087#1077#1088#1072#1090#1091#1088#1072)
      Title.Visible = False
      BottomAxis.Automatic = False
      BottomAxis.AutomaticMaximum = False
      BottomAxis.AutomaticMinimum = False
      BottomAxis.DateTimeFormat = 'h:MM:ss'
      BottomAxis.Grid.Color = clMedGray
      BottomAxis.Grid.SmallDots = True
      BottomAxis.Maximum = 100.000000000000000000
      BottomAxis.Title.Caption = #1042#1088#1077#1084#1103', '#1095':'#1084#1084':'#1089#1089
      LeftAxis.Automatic = False
      LeftAxis.AutomaticMaximum = False
      LeftAxis.AutomaticMinimum = False
      LeftAxis.Grid.Color = 12615680
      LeftAxis.Grid.SmallDots = True
      LeftAxis.LabelsFont.Color = 12615680
      LeftAxis.Maximum = 100.000000000000000000
      RightAxis.Automatic = False
      RightAxis.AutomaticMaximum = False
      RightAxis.AutomaticMinimum = False
      RightAxis.LabelsFont.Color = clBlue
      RightAxis.Visible = False
      TopAxis.Visible = False
      View3D = False
      View3DWalls = False
      Zoom.Brush.Style = bsSolid
      Zoom.Pen.Color = clAqua
      Align = alClient
      BevelOuter = bvNone
      Color = clWhite
      PopupMenu = pmChartTemp
      TabOrder = 1
      Areas = <>
      Lines = <>
      LineTextFmt = '%.2f'
      ColorPaletteIndex = 13
      object Button1: TButton
        Left = 296
        Top = 152
        Width = 75
        Height = 25
        Caption = 'Button1'
        TabOrder = 0
        Visible = False
        OnClick = Button1Click
      end
      object Series1: TFastLineSeries
        Marks.Arrow.Visible = True
        Marks.Callout.Brush.Color = clBlack
        Marks.Callout.Arrow.Visible = True
        Marks.Visible = False
        SeriesColor = clLime
        DrawAllPointsStyle = daMinMax
        FastPen = True
        LinePen.Color = clLime
        LinePen.Width = 2
        TreatNulls = tnDontPaint
        XValues.DateTime = True
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
      end
      object Series2: TFastLineSeries
        Marks.Arrow.Visible = True
        Marks.Callout.Brush.Color = clBlack
        Marks.Callout.Arrow.Visible = True
        Marks.Visible = False
        SeriesColor = clRed
        DrawAllPointsStyle = daMinMax
        FastPen = True
        LinePen.Color = clRed
        LinePen.Width = 2
        XValues.DateTime = True
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
      end
      object Series3: TFastLineSeries
        Marks.Arrow.Visible = True
        Marks.Callout.Brush.Color = clBlack
        Marks.Callout.Arrow.Visible = True
        Marks.Visible = False
        SeriesColor = 10485760
        VertAxis = aRightAxis
        DrawAllPointsStyle = daMinMax
        FastPen = True
        LinePen.Color = 10485760
        LinePen.Width = 2
        XValues.DateTime = True
        XValues.Name = 'X'
        XValues.Order = loAscending
        YValues.Name = 'Y'
        YValues.Order = loNone
      end
    end
  end
  object pmChartTemp: TPopupMenu
    Left = 128
    Top = 544
    object N1: TMenuItem
      Caption = #1058#1077#1084#1087#1077#1088#1072#1090#1091#1088#1072' '#1084#1072#1082#1089
      Visible = False
      OnClick = N1Click
    end
    object N2: TMenuItem
      Caption = #1058#1077#1084#1087#1077#1088#1072#1090#1091#1088#1072' '#1084#1080#1085
      Visible = False
      OnClick = N2Click
    end
    object N5: TMenuItem
      Caption = #1040#1074#1090#1086#1084#1072#1089#1096#1090#1072#1073' '#1058#1077#1084#1087#1077#1088#1072#1090#1091#1088#1072
      Visible = False
      OnClick = N5Click
    end
    object N6: TMenuItem
      Caption = #1040#1074#1090#1086#1084#1072#1089#1096#1090#1072#1073' '#1074#1088#1077#1084#1103
      Visible = False
      OnClick = N6Click
    end
  end
  object ActionList1: TActionList
    Left = 392
    Top = 8
    object aSetGain: TAction
      Caption = 'SetGain'
      OnExecute = aSetGainExecute
    end
    object aSetUonSiPM: TAction
      Caption = 'aSetUonSiPM'
      OnExecute = aSetUonSiPMExecute
    end
    object aGetGain: TAction
      Caption = 'aGetGain'
      OnExecute = aGetGainExecute
    end
    object aGetUonSiPM: TAction
      Caption = 'aGetUonSiPM'
      OnExecute = aGetUonSiPMExecute
    end
    object aSetTChetImp: TAction
      Caption = 'aSetTChetImp'
      OnExecute = aSetTChetImpExecute
    end
    object aSetTTemp: TAction
      Caption = 'aSetTTemp'
      OnExecute = aSetTTempExecute
    end
    object aGetTTemp: TAction
      Caption = 'aGetTTemp'
      OnExecute = aGetTTempExecute
    end
    object aGetTChetImp: TAction
      Caption = 'aGetTChetImp'
      OnExecute = aGetTChetImpExecute
    end
    object aSetSrADC: TAction
      Caption = 'aSetSrADC'
      OnExecute = aSetSrADCExecute
    end
    object aSetSrTemp: TAction
      Caption = 'aSetSrTemp'
      OnExecute = aSetSrTempExecute
    end
    object aSetSrChetImp: TAction
      Caption = 'aSetSrChetImp'
      OnExecute = aSetSrChetImpExecute
    end
    object aGetSrADC: TAction
      Caption = 'aGetSrADC'
      OnExecute = aGetSrADCExecute
    end
    object aGetSrTemp: TAction
      Caption = 'aGetSrTemp'
      OnExecute = aGetSrTempExecute
    end
    object aGetSrChetImp: TAction
      Caption = 'aGetSrChetImp'
      OnExecute = aGetSrChetImpExecute
    end
    object aGetU33: TAction
      Caption = 'aGetU33'
      OnExecute = aGetU33Execute
    end
    object aSetPorog: TAction
      Caption = 'aSetPorog'
      OnExecute = aSetPorogExecute
    end
    object aGetPorog: TAction
      Caption = 'aGetPorog'
      OnExecute = aGetPorogExecute
    end
    object aSetUSmeTermo: TAction
      Caption = 'aSetUSmeTermo'
      OnExecute = aSetUSmeTermoExecute
    end
    object aGetUSmeTermo: TAction
      Caption = 'aGetUSmeTermo'
      OnExecute = aGetUSmeTermoExecute
    end
    object aSetKTermo: TAction
      Caption = 'aSetKTermo'
      OnExecute = aSetKTermoExecute
    end
    object aGetKTermo: TAction
      Caption = 'aGetKTermo'
      OnExecute = aGetKTermoExecute
    end
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 100
    OnTimer = Timer1Timer
  end
  object PopupMenu1: TPopupMenu
    Left = 224
    Top = 8
    object ShowHidememo1: TMenuItem
      Caption = 'Show/Hide memo'
      OnClick = ShowHidememo1Click
    end
  end
end
