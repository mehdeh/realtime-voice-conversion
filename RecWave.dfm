object Form1: TForm1
  Left = 1
  Top = 1
  BorderStyle = bsDialog
  Caption = 'Voice Conversion By Mehdi Dehghani'
  ClientHeight = 408
  ClientWidth = 616
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -15
  Font.Name = 'Nazanin'
  Font.Style = [fsBold]
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 24
  object Image3: TImage
    Left = 256
    Top = 24
    Width = 65
    Height = 49
    Stretch = True
  end
  object Start: TSpeedButton
    Left = 233
    Top = 104
    Width = 65
    Height = 33
    Caption = 'Start'
    OnClick = StartClick
  end
  object Stop: TSpeedButton
    Left = 304
    Top = 104
    Width = 71
    Height = 33
    Caption = 'Stop'
    OnClick = StopClick
  end
  object Minimize: TSpeedButton
    Left = 432
    Top = 8
    Width = 86
    Height = 33
    Caption = 'Minimize'
    OnClick = MinimizeClick
  end
  object Exit: TSpeedButton
    Left = 524
    Top = 8
    Width = 83
    Height = 33
    Caption = 'Close'
    OnClick = ExitClick
  end
  object SaveInToFile: TSpeedButton
    Left = 95
    Top = 8
    Width = 82
    Height = 33
    Caption = 'Save In'
    OnClick = SaveInToFileClick
  end
  object SaveOutToFile: TSpeedButton
    Left = 8
    Top = 8
    Width = 81
    Height = 33
    Caption = 'Save Out'
    OnClick = SaveOutToFileClick
  end
  object playmusic: TSpeedButton
    Left = 240
    Top = 143
    Width = 129
    Height = 37
    Caption = 'Play Background'
    OnClick = PlayMusicClick
  end
  object Stopmusic: TSpeedButton
    Left = 240
    Top = 180
    Width = 129
    Height = 38
    Caption = 'Stop Background'
    OnClick = StopMusicClick
  end
  object MediaPlayer1: TMediaPlayer
    Left = 152
    Top = 207
    Width = 334
    Height = 31
    FileName = 'E:\Project\Prog delphi\Kharazmi\Simple RecordBase\Music.wav'
    Visible = False
    TabOrder = 1
    OnNotify = MediaPlayer1Notify
  end
  object Panel1: TPanel
    Left = 24
    Top = 56
    Width = 203
    Height = 145
    BevelOuter = bvNone
    Color = clMoneyGreen
    TabOrder = 2
    object Image1: TImage
      Left = 0
      Top = 0
      Width = 203
      Height = 145
      Transparent = True
      OnClick = imagedraw
      OnDblClick = Image2DblClick
    end
  end
  object Panel2: TPanel
    Left = 381
    Top = 56
    Width = 203
    Height = 145
    BevelOuter = bvNone
    Color = clMoneyGreen
    TabOrder = 3
    object Image2: TImage
      Left = 0
      Top = 0
      Width = 203
      Height = 145
      Transparent = True
      OnClick = imagedraw
      OnDblClick = Image2DblClick
    end
  end
  object Memo1: TMemo
    Left = 17
    Top = 224
    Width = 73
    Height = 73
    TabOrder = 4
    Visible = False
  end
  object PageControl1: TPageControl
    Tag = 5
    Left = 96
    Top = 224
    Width = 443
    Height = 167
    ActivePage = TabSheet4
    BiDiMode = bdLeftToRight
    HotTrack = True
    MultiLine = True
    ParentBiDiMode = False
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = #1578#1606' '#1589#1583#1575
      object Label1: TLabel
        Left = 12
        Top = 11
        Width = 32
        Height = 13
        Caption = 'Label1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object SpeedButton1: TSpeedButton
        Left = 391
        Top = 4
        Width = 44
        Height = 31
        AllowAllUp = True
        Caption = #1582#1608#1583#1605
        Flat = True
        OnClick = SpeedButton1Click
      end
      object SpeedButton2: TSpeedButton
        Left = 343
        Top = 4
        Width = 48
        Height = 31
        AllowAllUp = True
        Caption = #1605#1585#1583
        Flat = True
        OnClick = SpeedButton2Click
      end
      object SpeedButton3: TSpeedButton
        Left = 392
        Top = 35
        Width = 43
        Height = 29
        AllowAllUp = True
        Caption = #1576#1670#1607
        Flat = True
        OnClick = SpeedButton3Click
      end
      object SpeedButton4: TSpeedButton
        Left = 343
        Top = 35
        Width = 48
        Height = 29
        AllowAllUp = True
        Caption = #1586#1606
        Flat = True
        OnClick = SpeedButton4Click
      end
      object SpeedButton5: TSpeedButton
        Left = 391
        Top = 64
        Width = 44
        Height = 31
        AllowAllUp = True
        Caption = #1606#1575#1586#1705
        Flat = True
        OnClick = SpeedButton5Click
      end
      object SpeedButton15: TSpeedButton
        Left = 343
        Top = 64
        Width = 48
        Height = 31
        Caption = #1585#1608#1576#1608#1578
        Flat = True
        OnClick = SpeedButton15Click
      end
      object Label7: TLabel
        Left = 12
        Top = 107
        Width = 32
        Height = 13
        Caption = 'Label7'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object TrackPitch1: TTrackBar
        Left = 1
        Top = 31
        Width = 342
        Height = 25
        Max = 50
        Min = -20
        Frequency = 2
        TabOrder = 1
        OnChange = TrackPitch1Change
      end
      object TrackPitch2: TTrackBar
        Left = 1
        Top = 75
        Width = 342
        Height = 30
        Max = 50
        Min = -20
        Frequency = 2
        TabOrder = 2
        TickMarks = tmTopLeft
        OnChange = TrackPitch2Change
      end
      object TrackPitch: TTrackBar
        Left = 1
        Top = 56
        Width = 342
        Height = 23
        Max = 50
        Min = -20
        PageSize = 1
        Frequency = 2
        TabOrder = 0
        TickMarks = tmBoth
        TickStyle = tsNone
        OnChange = TrackPitchChange
      end
    end
    object TabSheet2: TTabSheet
      Caption = #1578#1606#1592#1610#1605#1575#1578
      ImageIndex = 1
      object GroupBox1: TGroupBox
        Left = 224
        Top = -3
        Width = 201
        Height = 83
        BiDiMode = bdRightToLeft
        Caption = #1605#1583#1578' '#1586#1605#1575#1606' '#1590#1576#1591' '#1589#1583#1575
        ParentBiDiMode = False
        TabOrder = 2
        object Label10: TLabel
          Left = 11
          Top = 19
          Width = 38
          Height = 13
          Caption = 'Label10'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object TrackTime1: TTrackBar
          Left = 8
          Top = 36
          Width = 191
          Height = 23
          Max = 60
          Min = 1
          Position = 5
          TabOrder = 0
          TickMarks = tmBoth
          TickStyle = tsNone
          OnChange = TrackTime1Change
        end
      end
      object GroupBox2: TGroupBox
        Left = 0
        Top = -3
        Width = 217
        Height = 82
        BiDiMode = bdRightToLeft
        Caption = #1608#1602#1601#1607
        ParentBiDiMode = False
        TabOrder = 0
        object Label5: TLabel
          Left = 17
          Top = 19
          Width = 32
          Height = 13
          Caption = 'Label5'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object TrackWait: TTrackBar
          Left = 16
          Top = 36
          Width = 199
          Height = 23
          Max = 100
          Min = 1
          Position = 3
          TabOrder = 0
          TickMarks = tmBoth
          TickStyle = tsNone
          OnChange = TrackWaitChange
        end
      end
      object GroupBox3: TGroupBox
        Left = 0
        Top = 61
        Width = 435
        Height = 67
        BiDiMode = bdRightToLeft
        Caption = #1575#1606#1578#1582#1575#1576' '#1605#1608#1586#1610#1705
        Color = clBtnFace
        ParentBiDiMode = False
        ParentColor = False
        TabOrder = 1
        object SpeedButton20: TSpeedButton
          Left = 4
          Top = 23
          Width = 71
          Height = 25
          Caption = #1575#1606#1578#1582#1575#1576' '#1601#1575#1610#1604
          OnClick = SpeedButton20Click
        end
        object Edit1: TEdit
          Left = 80
          Top = 24
          Width = 345
          Height = 21
          BiDiMode = bdLeftToRight
          Color = clMoneyGreen
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentBiDiMode = False
          ParentFont = False
          ReadOnly = True
          TabOrder = 0
        end
      end
    end
    object TabSheet3: TTabSheet
      Caption = #1601#1610#1604#1578#1585
      ImageIndex = 2
      object Label3: TLabel
        Left = 297
        Top = 67
        Width = 32
        Height = 13
        Caption = 'Label3'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 297
        Top = 7
        Width = 32
        Height = 13
        Caption = 'Label4'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 339
        Top = 3
        Width = 79
        Height = 24
        Caption = ':      '#1601#1585#1705#1575#1606#1587' '#1576#1575#1604#1575
      end
      object Label6: TLabel
        Left = 335
        Top = 61
        Width = 82
        Height = 24
        Caption = ':   '#1601#1585#1705#1575#1606#1587' '#1662#1575#1610#1610#1606
      end
      object FrequencyLow: TTrackBar
        Left = 8
        Top = 83
        Width = 417
        Height = 33
        Max = 600
        Frequency = 20
        TabOrder = 0
        TickMarks = tmTopLeft
        OnChange = FrequencyLowChange
      end
      object FrequencyHigh: TTrackBar
        Left = 8
        Top = 28
        Width = 417
        Height = 35
        Max = 600
        Frequency = 20
        Position = 295
        TabOrder = 1
        OnChange = FrequencyHighChange
      end
    end
    object TabSheet4: TTabSheet
      Caption = #1607#1605#1608#1575#1585#1587#1575#1586
      ImageIndex = 6
      object SpeedButton16: TSpeedButton
        Left = 392
        Top = 8
        Width = 41
        Height = 23
        Caption = '1'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = SpeedButton16Click
      end
      object SpeedButton17: TSpeedButton
        Left = 392
        Top = 31
        Width = 41
        Height = 21
        Caption = '2'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = SpeedButton17Click
      end
      object SpeedButton18: TSpeedButton
        Left = 392
        Top = 52
        Width = 41
        Height = 23
        Caption = '3'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = SpeedButton18Click
      end
      object SpeedButton19: TSpeedButton
        Left = 392
        Top = 75
        Width = 41
        Height = 22
        Caption = '4'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = SpeedButton19Click
      end
      object Label8: TLabel
        Left = 371
        Top = 105
        Width = 20
        Height = 13
        Caption = 'KHz'
        Font.Charset = ARABIC_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label9: TLabel
        Left = 0
        Top = -2
        Width = 3
        Height = 13
        Caption = ' '
        Font.Charset = ARABIC_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
    end
    object TabSheet5: TTabSheet
      Caption = #1576#1610#1588#1578#1585
      ImageIndex = 7
      object Oder3: TSpeedButton
        Left = 73
        Top = 8
        Width = 66
        Height = 25
        GroupIndex = 1
        Caption = '3'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Oder2: TSpeedButton
        Left = 8
        Top = 59
        Width = 65
        Height = 24
        GroupIndex = 1
        Caption = '2'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Oder1: TSpeedButton
        Left = 8
        Top = 33
        Width = 65
        Height = 26
        GroupIndex = 1
        Caption = '1'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Oder0: TSpeedButton
        Left = 8
        Top = 8
        Width = 65
        Height = 25
        GroupIndex = 1
        Down = True
        Caption = #1662#1610#1588' '#1601#1585#1590
        Flat = True
      end
      object Oder4: TSpeedButton
        Left = 73
        Top = 33
        Width = 66
        Height = 26
        GroupIndex = 1
        Caption = '4'
        Flat = True
        Font.Charset = ARABIC_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Oder5: TSpeedButton
        Left = 73
        Top = 59
        Width = 66
        Height = 24
        GroupIndex = 1
        Caption = '5'
        Flat = True
        Font.Charset = ARABIC_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Oder6: TSpeedButton
        Left = 139
        Top = 8
        Width = 64
        Height = 25
        GroupIndex = 1
        Caption = '6'
        Flat = True
        Font.Charset = ARABIC_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Oder7: TSpeedButton
        Left = 139
        Top = 33
        Width = 64
        Height = 26
        GroupIndex = 1
        Caption = '7'
        Flat = True
        Font.Charset = ARABIC_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Oder8: TSpeedButton
        Left = 139
        Top = 59
        Width = 64
        Height = 24
        GroupIndex = 1
        Caption = '8'
        Flat = True
        Font.Charset = ARABIC_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
    end
    object TabSheet6: TTabSheet
      Caption = #1662#1608#1587#1578
      ImageIndex = 7
      object SpeedButton6: TSpeedButton
        Left = 8
        Top = 8
        Width = 120
        Height = 33
        GroupIndex = 1
        Down = True
        Caption = #1662#1610#1588' '#1601#1585#1590
        Flat = True
        OnClick = SpeedButton6Click
      end
      object SpeedButton7: TSpeedButton
        Left = 8
        Top = 43
        Width = 120
        Height = 29
        GroupIndex = 1
        Caption = '1'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = SpeedButton7Click
      end
      object SpeedButton8: TSpeedButton
        Left = 7
        Top = 77
        Width = 120
        Height = 30
        GroupIndex = 1
        Caption = '2'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = SpeedButton8Click
      end
      object SpeedButton9: TSpeedButton
        Left = 144
        Top = 75
        Width = 120
        Height = 29
        GroupIndex = 1
        Caption = '5'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = SpeedButton9Click
      end
      object SpeedButton10: TSpeedButton
        Left = 144
        Top = 40
        Width = 120
        Height = 31
        GroupIndex = 1
        Caption = '4'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = SpeedButton10Click
      end
      object SpeedButton11: TSpeedButton
        Left = 144
        Top = 7
        Width = 120
        Height = 30
        GroupIndex = 1
        Caption = '3'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = SpeedButton11Click
      end
      object SpeedButton12: TSpeedButton
        Left = 280
        Top = 40
        Width = 120
        Height = 31
        GroupIndex = 1
        Caption = '6'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = SpeedButton12Click
      end
    end
    object TabSheet7: TTabSheet
      Caption = #1586#1576#1575#1606
      ImageIndex = 7
      object SpeedButton13: TSpeedButton
        Left = 56
        Top = 16
        Width = 121
        Height = 33
        GroupIndex = 1
        Down = True
        Caption = #1601#1575#1585#1587#1610
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Nazanin'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = SpeedButton13Click
      end
      object SpeedButton14: TSpeedButton
        Left = 56
        Top = 72
        Width = 121
        Height = 33
        GroupIndex = 1
        Caption = 'English'
        Flat = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        OnClick = SpeedButton14Click
      end
    end
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 1
    OnTimer = Timer1Timer
    Left = 531
    Top = 200
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 532
    Top = 229
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Audio *.wav;*.mp3;*.mid|*.wav;*.mp3;*.mid'
    Left = 504
    Top = 200
  end
end
