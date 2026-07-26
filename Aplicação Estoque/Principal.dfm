object FormPrincipal: TFormPrincipal
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Gestor de Estoque'
  ClientHeight = 225
  ClientWidth = 453
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 15
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 453
    Height = 225
    Align = alClient
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 16
      Width = 99
      Height = 15
      Caption = 'Nome do Produto:'
    end
    object Label2: TLabel
      Left = 16
      Top = 56
      Width = 65
      Height = 15
      Caption = 'Quantidade:'
    end
    object Label3: TLabel
      Left = 16
      Top = 96
      Width = 94
      Height = 15
      Caption = 'Itens cadastrados:'
    end
    object EditNome: TEdit
      Left = 121
      Top = 13
      Width = 184
      Height = 23
      CharCase = ecUpperCase
      TabOrder = 0
      Text = 'EDITNOME'
    end
    object EditQuantidade: TEdit
      Left = 121
      Top = 53
      Width = 121
      Height = 23
      TabOrder = 1
      Text = 'EditQuantidade'
    end
    object MemoItens: TMemo
      Left = 16
      Top = 117
      Width = 417
      Height = 89
      Lines.Strings = (
        '')
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 2
    end
    object BotaoCadastrar: TBitBtn
      Left = 336
      Top = 12
      Width = 97
      Height = 25
      Caption = 'Cadastrar'
      Kind = bkOK
      NumGlyphs = 2
      TabOrder = 3
      OnClick = BotaoCadastrarClick
    end
    object BotaoExcluir: TBitBtn
      Left = 336
      Top = 52
      Width = 97
      Height = 25
      Caption = 'Excluir'
      Kind = bkCancel
      NumGlyphs = 2
      TabOrder = 4
      OnClick = BotaoExcluirClick
    end
  end
end
