object dmTipoVeiculo: TdmTipoVeiculo
  OldCreateOrder = False
  Left = 348
  Top = 365
  Height = 288
  Width = 524
  object qVisao: TQuery
    AfterOpen = qVisaoAfterOpen
    AfterScroll = qVisaoAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM( SELECT * FROM'
      'CRMTIPOVEICULO'
      ')X')
    Left = 24
    Top = 8
    object qVisaoIDTIPOVEICULO: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDTIPOVEICULO'
    end
    object qVisaoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o Pesagem'
      FieldName = 'DESCRICAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoHSEGUNDAPESAGEM: TSmallintField
      Tag = 1
      DisplayLabel = 'Segunda Pesagem'
      FieldName = 'HSEGUNDAPESAGEM'
    end
  end
  object qCadastro: TQuery
    AfterInsert = qCadastroAfterInsert
    DatabaseName = 'BD'
    DataSource = dsVisao
    RequestLive = True
    SQL.Strings = (
      'SELECT * FROM '
      'CRMTIPOVEICULO'
      'WHERE IDTIPOVEICULO = :IDTIPOVEICULO')
    Left = 24
    Top = 96
    ParamData = <
      item
        DataType = ftInteger
        Name = 'IDTIPOVEICULO'
        ParamType = ptUnknown
        Size = 4
      end>
    object qCadastroIDTIPOVEICULO: TIntegerField
      FieldName = 'IDTIPOVEICULO'
      Origin = 'BD.CRMTIPOVEICULO.IDTIPOVEICULO'
    end
    object qCadastroDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMTIPOVEICULO.DESCRICAO'
      FixedChar = True
      Size = 30
    end
    object qCadastroHSEGUNDAPESAGEM: TSmallintField
      FieldName = 'HSEGUNDAPESAGEM'
      Origin = 'BD.CRMTIPOVEICULO.HSEGUNDAPESAGEM'
    end
  end
  object dsVisao: TDataSource
    DataSet = qVisao
    Left = 64
    Top = 8
  end
  object dsCadastro: TDataSource
    DataSet = qCadastro
    Left = 72
    Top = 96
  end
end
