object dmVeiculo: TdmVeiculo
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 904
  Top = 319
  Height = 273
  Width = 354
  object qVisao: TQuery
    AfterScroll = qVisaoAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      'FROM CRMVEICULO'
      'WHERE CODCOLIGADA =:CODCOLIGADA')
    Left = 48
    Top = 8
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qVisaoCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMVEICULO.CODCOLIGADA'
    end
    object qVisaoIDVEICULO: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDVEICULO'
      Origin = 'BD.CRMVEICULO.IDVEICULO'
    end
    object qVisaoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMVEICULO.DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qVisaoTIPO: TStringField
      Tag = 1
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      Origin = 'BD.CRMVEICULO.TIPO'
      FixedChar = True
      Size = 30
    end
    object qVisaoPLACA: TStringField
      Tag = 1
      DisplayLabel = 'Placa'
      FieldName = 'PLACA'
      Origin = 'BD.CRMVEICULO.PLACA'
      FixedChar = True
      Size = 30
    end
    object qVisaoTARA: TFloatField
      Tag = 1
      DisplayLabel = 'Tara'
      FieldName = 'TARA'
      Origin = 'BD.CRMVEICULO.TARA'
      DisplayFormat = '##,###,###0.0000'
    end
    object qVisaoPESOLIQUIDO: TFloatField
      Tag = 1
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PESOLIQUIDO'
      Origin = 'BD.CRMVEICULO.PESOLIQUIDO'
      DisplayFormat = '##,###,###0.0000'
    end
    object qVisaoDATACRIACAO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Cria'#231#227'o'
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMVEICULO.DATACRIACAO'
    end
    object qVisaoUSUARIOCRIACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Cria'#231#227'o'
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMVEICULO.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoDATAALTERACAO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMVEICULO.DATAALTERACAO'
    end
    object qVisaoUSUARIOALTERACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMVEICULO.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
  end
  object dsVisao: TDataSource
    DataSet = qVisao
    Left = 16
    Top = 8
  end
  object qEtd: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODETD, NOME'
      'FROM GETD'
      'ORDER BY NOME'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 224
    Top = 56
    object qEtdCODETD: TStringField
      FieldName = 'CODETD'
      Origin = 'BD.GETD.CODETD'
      FixedChar = True
      Size = 2
    end
    object qEtdNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.GETD.NOME'
      FixedChar = True
      Size = 40
    end
  end
  object dsEtd: TDataSource
    DataSet = qEtd
    Left = 192
    Top = 56
  end
  object qTra: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODTRANSPORTADORA CODTRA,  NOME'
      'FROM CRMTRANSPORTADORA'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 224
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    object qTraCODTRA: TStringField
      FieldName = 'CODTRA'
      Origin = 'BD.TTRA.CODTRA'
      FixedChar = True
      Size = 5
    end
    object qTraNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.TTRA.NOME'
      FixedChar = True
      Size = 40
    end
  end
  object dsTra: TDataSource
    DataSet = qTra
    Left = 192
    Top = 16
  end
  object dsCadastro: TDataSource
    DataSet = qCadastro
    Left = 16
    Top = 56
  end
  object qCadastro: TQuery
    AfterInsert = qCadastroAfterInsert
    AfterEdit = qCadastroAfterEdit
    DatabaseName = 'BD'
    DataSource = dsVisao
    RequestLive = True
    SQL.Strings = (
      'SELECT * '
      'FROM CRMVEICULO'
      'WHERE CODCOLIGADA =:CODCOLIGADA'
      '      AND IDVEICULO= :IDVEICULO')
    Left = 48
    Top = 56
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'IDVEICULO'
        ParamType = ptUnknown
        Size = 4
      end>
    object qCadastroCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMVEICULO.CODCOLIGADA'
    end
    object qCadastroIDVEICULO: TIntegerField
      FieldName = 'IDVEICULO'
      Origin = 'BD.CRMVEICULO.IDVEICULO'
    end
    object qCadastroDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMVEICULO.DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qCadastroTIPO: TStringField
      FieldName = 'TIPO'
      Origin = 'BD.CRMVEICULO.TIPO'
      FixedChar = True
      Size = 30
    end
    object qCadastroPLACA: TStringField
      FieldName = 'PLACA'
      Origin = 'BD.CRMVEICULO.PLACA'
      EditMask = 'LLL\-9999;1;_'
      FixedChar = True
      Size = 30
    end
    object qCadastroTARA: TFloatField
      FieldName = 'TARA'
      Origin = 'BD.CRMVEICULO.TARA'
      DisplayFormat = '##,###,###0.0000'
    end
    object qCadastroPESOLIQUIDO: TFloatField
      FieldName = 'PESOLIQUIDO'
      Origin = 'BD.CRMVEICULO.PESOLIQUIDO'
      DisplayFormat = '##,###,###0.0000'
    end
    object qCadastroDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMVEICULO.DATACRIACAO'
    end
    object qCadastroUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMVEICULO.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qCadastroDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMVEICULO.DATAALTERACAO'
    end
    object qCadastroUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMVEICULO.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qCadastroIDTIPOVEICULO: TIntegerField
      FieldName = 'IDTIPOVEICULO'
      Origin = 'BD.CRMVEICULO.IDTIPOVEICULO'
    end
    object qCadastroCODETD: TStringField
      FieldName = 'CODETD'
      Size = 2
    end
    object qCadastroCODFILIAL: TIntegerField
      FieldName = 'CODFILIAL'
      Origin = 'BD.CRMVEICULO.CODFILIAL'
    end
  end
  object qTipoVeiculo: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDTIPOVEICULO, DESCRICAO'
      'FROM CRMTIPOVEICULO'
      'ORDER BY DESCRICAO'
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 224
    Top = 96
    object qTipoVeiculoIDTIPOVEICULO: TIntegerField
      FieldName = 'IDTIPOVEICULO'
      Origin = 'BD.CRMTIPOVEICULO.IDTIPOVEICULO'
    end
    object qTipoVeiculoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMTIPOVEICULO.DESCRICAO'
      FixedChar = True
      Size = 30
    end
  end
  object dsTipoVeiculo: TDataSource
    DataSet = qTipoVeiculo
    Left = 192
    Top = 96
  end
end
