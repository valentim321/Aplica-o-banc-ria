object frmTelaCadastrarConta: TfrmTelaCadastrarConta
  Left = 0
  Top = 0
  Caption = 'Banco Athens 12'
  ClientHeight = 406
  ClientWidth = 347
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 15
  object pnlPrincipal: TPanel
    Left = 0
    Top = 0
    Width = 347
    Height = 406
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 478
    object grpCadastro: TGroupBox
      Left = 16
      Top = 16
      Width = 305
      Height = 153
      Caption = 'Login'
      TabOrder = 0
      object lbledtCPF: TLabeledEdit
        Left = 16
        Top = 48
        Width = 185
        Height = 23
        EditLabel.Width = 95
        EditLabel.Height = 15
        EditLabel.Caption = 'CPF Titular (USER)'
        TabOrder = 0
        Text = ''
      end
      object lbledtSenha: TLabeledEdit
        Left = 16
        Top = 101
        Width = 185
        Height = 23
        EditLabel.Width = 32
        EditLabel.Height = 15
        EditLabel.Caption = 'Senha'
        TabOrder = 1
        Text = ''
      end
    end
    object btnCadastrar: TButton
      Left = 57
      Top = 344
      Width = 129
      Height = 41
      Caption = 'Cadastrar'
      TabOrder = 2
      OnClick = btnCadastrarClick
    end
    object btnCancelar: TButton
      Left = 192
      Top = 344
      Width = 129
      Height = 41
      Caption = 'Cancelar'
      ModalResult = 2
      TabOrder = 3
    end
    object grpDados: TGroupBox
      Left = 16
      Top = 183
      Width = 305
      Height = 138
      Caption = 'Dados'
      TabOrder = 1
      object lbledtDataNascimento: TLabeledEdit
        Left = 168
        Top = 87
        Width = 73
        Height = 23
        EditLabel.Width = 105
        EditLabel.Height = 15
        EditLabel.Caption = 'Data de nascimento'
        EditMask = '!99/99/0000;1;_'
        MaxLength = 10
        TabOrder = 2
        Text = '  /  /    '
      end
      object lbledtNome: TLabeledEdit
        Left = 16
        Top = 34
        Width = 225
        Height = 23
        EditLabel.Width = 87
        EditLabel.Height = 15
        EditLabel.Caption = 'Nome completo'
        TabOrder = 0
        Text = ''
      end
      object lbledtTelefone: TLabeledEdit
        Left = 16
        Top = 87
        Width = 137
        Height = 23
        EditLabel.Width = 44
        EditLabel.Height = 15
        EditLabel.Caption = 'Telefone'
        TabOrder = 1
        Text = ''
      end
    end
  end
end
