object fSelecionaFiltro: TfSelecionaFiltro
  Left = 331
  Top = 187
  Width = 343
  Height = 385
  BorderIcons = [biSystemMenu]
  Caption = ' [00012] - Filtros'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poMainFormCenter
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 234
    Height = 347
    Align = alClient
    TabOrder = 0
    object dbgFil: TDBGrid
      Left = 1
      Top = 1
      Width = 232
      Height = 345
      Align = alClient
      DataSource = dtsFil
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      PopupMenu = pmFiltro
      TabOrder = 0
      TitleFont.Charset = ANSI_CHARSET
      TitleFont.Color = clNavy
      TitleFont.Height = -11
      TitleFont.Name = 'Arial'
      TitleFont.Style = [fsBold]
      OnDblClick = dbgFilDblClick
      OnExit = dbgFilExit
      OnKeyPress = dbgFilKeyPress
      Columns = <
        item
          Expanded = False
          FieldName = 'DESCRICAO'
          Width = 188
          Visible = True
        end>
    end
  end
  object Panel2: TPanel
    Left = 234
    Top = 0
    Width = 93
    Height = 347
    Align = alRight
    TabOrder = 1
    object btnNovo: TSpeedButton
      Left = 6
      Top = 8
      Width = 81
      Height = 22
      Caption = '&Novo'
      OnClick = btnNovoClick
    end
    object btnEditar: TSpeedButton
      Left = 6
      Top = 36
      Width = 81
      Height = 22
      Caption = '&Editar'
      OnClick = btnEditarClick
    end
    object btnRenomear: TSpeedButton
      Left = 6
      Top = 64
      Width = 81
      Height = 22
      Caption = '&Renomear'
      OnClick = btnRenomearClick
    end
    object btnExcluir: TSpeedButton
      Left = 6
      Top = 92
      Width = 81
      Height = 22
      Caption = 'E&xcluir'
      OnClick = btnExcluirClick
    end
    object btnVerFiltro: TSpeedButton
      Left = 6
      Top = 120
      Width = 81
      Height = 22
      Caption = '&Ver Filtro'
      OnClick = btnOKClick
    end
    object btnCopiarFiltro: TSpeedButton
      Left = 6
      Top = 148
      Width = 81
      Height = 22
      Caption = '&Copiar Filtro'
      OnClick = btnCopiarFiltroClick
    end
    object btnAjuda: TSpeedButton
      Left = 6
      Top = 200
      Width = 81
      Height = 22
      Caption = '&Ajuda'
      OnClick = btnAjudaClick
    end
    object btnOK: TSpeedButton
      Left = 6
      Top = 309
      Width = 81
      Height = 22
      Caption = '&OK'
      OnClick = btnOKClick
    end
    object btnFechar: TSpeedButton
      Left = 6
      Top = 282
      Width = 81
      Height = 22
      Caption = '&Fechar'
      OnClick = btnFecharClick
    end
    object btnTodos: TSpeedButton
      Left = 6
      Top = 255
      Width = 81
      Height = 22
      Caption = '&Todos'
      OnClick = btnTodosClick
    end
  end
  object qFil: TQuery
    AfterInsert = qFilAfterInsert
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      'SELECT CODCOLIGADA, DESCRICAO,  ID FROM GFILTROS'
      'WHERE CODAPLICACAO = '#39'R'#39' AND'
      'TABELA = :V_TABELA AND'
      'CODCOLIGADA = :V_CODCOLIGADA AND'
      '(CODUSUARIO =:V_CODUSUARIO OR CODUSUARIO IS NULL)'
      'ORDER BY DESCRICAO')
    Left = 128
    Top = 72
    ParamData = <
      item
        DataType = ftString
        Name = 'V_TABELA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'V_CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'V_CODUSUARIO'
        ParamType = ptInput
      end>
    object qFilCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.GFILTROS.CODCOLIGADA'
    end
    object qFilDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.GFILTROS.DESCRICAO'
      FixedChar = True
      Size = 50
    end
    object qFilID: TIntegerField
      FieldName = 'ID'
      Origin = 'BD.GFILTROS.ID'
    end
  end
  object dtsFil: TDataSource
    DataSet = qFil
    Left = 168
    Top = 72
  end
  object qCondicao: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM GCONDICAO'
      'WHERE IDFILTRO = :V_IDFILTRO AND'
      'CODCOLIGADA = :V_CODCOLIGADA'
      'ORDER BY ID')
    Left = 128
    Top = 108
    ParamData = <
      item
        DataType = ftString
        Name = 'V_IDFILTRO'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'V_CODCOLIGADA'
        ParamType = ptInput
      end>
  end
  object QUlt: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT ISNULL( MAX(ID), 0 ) ULTIMO FROM GFILTROS'
      'WHERE CODCOLIGADA = :V_CODCOLIGADA '
      '')
    Left = 128
    Top = 144
    ParamData = <
      item
        DataType = ftString
        Name = 'V_CODCOLIGADA'
        ParamType = ptInput
      end>
    object QUltULTIMO: TIntegerField
      FieldName = 'ULTIMO'
    end
  end
  object QUltOrd: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT ISNULL( MAX(ORDEM), 0 ) ULTIMO FROM GCONDICAO'
      'WHERE IDFILTRO = :V_IDFILTRO AND'
      'CODCOLIGADA = :V_CODCOLIGADA '
      '')
    Left = 176
    Top = 112
    ParamData = <
      item
        DataType = ftString
        Name = 'V_IDFILTRO'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'V_CODCOLIGADA'
        ParamType = ptInput
      end>
    object QUltOrdULTIMO: TIntegerField
      FieldName = 'ULTIMO'
    end
  end
  object pmFiltro: TPopupMenu
    OnPopup = pmFiltroPopup
    Left = 104
    Top = 176
    object Global1: TMenuItem
      Caption = 'Global'
      OnClick = Global1Click
    end
    object Particular1: TMenuItem
      Caption = 'Particular'
      OnClick = Particular1Click
    end
  end
end
