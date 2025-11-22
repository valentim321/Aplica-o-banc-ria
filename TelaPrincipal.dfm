object frmTelaPrincipal: TfrmTelaPrincipal
  Left = 0
  Top = 0
  Caption = 'Sistema Banc'#225'rio'
  ClientHeight = 473
  ClientWidth = 466
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -17
  Font.Name = 'Segoe UI Symbol'
  Font.Style = [fsItalic]
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 23
  object pnlPrincipal: TPanel
    Left = 0
    Top = 0
    Width = 466
    Height = 473
    Align = alClient
    Color = clHighlightText
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Segoe UI Symbol'
    Font.Style = [fsItalic]
    ParentBackground = False
    ParentFont = False
    TabOrder = 0
    ExplicitWidth = 464
    ExplicitHeight = 465
    object grpConta: TGroupBox
      Left = 16
      Top = 16
      Width = 425
      Height = 153
      Caption = 'Conta Banc'#225'ria'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -20
      Font.Name = 'Segoe UI Symbol'
      Font.Style = [fsItalic]
      ParentFont = False
      TabOrder = 0
      object lblConta: TLabel
        Left = 24
        Top = 33
        Width = 51
        Height = 25
        Caption = 'Conta:'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -18
        Font.Name = 'Segoe UI Symbol'
        Font.Style = []
        ParentFont = False
      end
      object lblTitular: TLabel
        Left = 23
        Top = 67
        Width = 52
        Height = 25
        Caption = 'Titular:'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -18
        Font.Name = 'Segoe UI Symbol'
        Font.Style = []
        ParentFont = False
      end
      object lblSaldo: TLabel
        Left = 24
        Top = 107
        Width = 49
        Height = 25
        Caption = 'Saldo:'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -18
        Font.Name = 'Segoe UI Symbol'
        Font.Style = []
        ParentFont = False
      end
    end
    object grpOperacao: TGroupBox
      Left = 16
      Top = 175
      Width = 425
      Height = 114
      Caption = 'Opera'#231#227'o'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -20
      Font.Name = 'Segoe UI Symbol'
      Font.Style = [fsItalic]
      ParentFont = False
      TabOrder = 1
      object rdbDepositar: TRadioButton
        Left = 24
        Top = 40
        Width = 113
        Height = 25
        Caption = 'Depositar'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -18
        Font.Name = 'Segoe UI Symbol'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object rdbSacar: TRadioButton
        Left = 24
        Top = 71
        Width = 113
        Height = 26
        Caption = 'Sacar'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -18
        Font.Name = 'Segoe UI Symbol'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
      object lbledtValor: TLabeledEdit
        Left = 159
        Top = 64
        Width = 113
        Height = 33
        EditLabel.Width = 35
        EditLabel.Height = 20
        EditLabel.Caption = 'Valor'
        EditLabel.Font.Charset = ANSI_CHARSET
        EditLabel.Font.Color = clWindowText
        EditLabel.Font.Height = -15
        EditLabel.Font.Name = 'Segoe UI Symbol'
        EditLabel.Font.Style = []
        EditLabel.ParentFont = False
        TabOrder = 2
        Text = ''
      end
      object btnConcluir: TButton
        Left = 296
        Top = 64
        Width = 105
        Height = 33
        Caption = 'Concluir'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -20
        Font.Name = 'Segoe UI Symbol'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        OnClick = btnConcluirClick
      end
    end
    object grpExtrato: TGroupBox
      Left = 16
      Top = 304
      Width = 425
      Height = 145
      Caption = 'Extrato'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -20
      Font.Name = 'Segoe UI Symbol'
      Font.Style = [fsItalic]
      ParentFont = False
      TabOrder = 2
      object mmoExtrato: TMemo
        Left = 2
        Top = 30
        Width = 421
        Height = 113
        Align = alClient
        BevelOuter = bvNone
        BorderStyle = bsNone
        Lines.Strings = (
          '')
        ScrollBars = ssVertical
        TabOrder = 0
      end
    end
  end
end
