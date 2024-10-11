object dmTransportadora: TdmTransportadora
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 650
  Top = 117
  Height = 395
  Width = 423
  object qVisao: TQuery
    AfterScroll = qVisaoAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * '
      'FROM CRMTRANSPORTADORA'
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
      Origin = 'BD.CRMTRANSPORTADORA.CODCOLIGADA'
    end
    object qVisaoCODTRANSPORTADORA: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Transportadora'
      FieldName = 'CODTRANSPORTADORA'
      Origin = 'BD.CRMTRANSPORTADORA.CODTRANSPORTADORA'
      FixedChar = True
      Size = 30
    end
    object qVisaoNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.CRMTRANSPORTADORA.NOME'
      FixedChar = True
      Size = 100
    end
    object qVisaoRUA: TStringField
      Tag = 1
      DisplayLabel = 'Logradouro'
      FieldName = 'RUA'
      Origin = 'BD.CRMTRANSPORTADORA.RUA'
      FixedChar = True
      Size = 100
    end
    object qVisaoNUMERO: TStringField
      Tag = 1
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NUMERO'
      Origin = 'BD.CRMTRANSPORTADORA.NUMERO'
      FixedChar = True
      Size = 100
    end
    object qVisaoBAIRRO: TStringField
      Tag = 1
      DisplayLabel = 'Bairro'
      FieldName = 'BAIRRO'
      Origin = 'BD.CRMTRANSPORTADORA.BAIRRO'
      FixedChar = True
      Size = 40
    end
    object qVisaoCEP: TStringField
      Tag = 1
      DisplayLabel = 'Cep.'
      FieldName = 'CEP'
      Origin = 'BD.CRMTRANSPORTADORA.CEP'
      FixedChar = True
      Size = 18
    end
    object qVisaoCIDADE: TStringField
      Tag = 1
      DisplayLabel = 'Cidade'
      FieldName = 'CIDADE'
      Origin = 'BD.CRMTRANSPORTADORA.CIDADE'
      FixedChar = True
      Size = 40
    end
    object qVisaoCODETD: TStringField
      Tag = 1
      DisplayLabel = 'Estado'
      FieldName = 'CODETD'
      Origin = 'BD.CRMTRANSPORTADORA.CODETD'
      FixedChar = True
      Size = 2
    end
    object qVisaoCPF: TStringField
      Tag = 1
      FieldName = 'CPF'
      Origin = 'BD.CRMTRANSPORTADORA.CPF'
      FixedChar = True
      Size = 30
    end
    object qVisaoRG: TStringField
      Tag = 1
      FieldName = 'RG'
      Origin = 'BD.CRMTRANSPORTADORA.RG'
      FixedChar = True
      Size = 30
    end
    object qVisaoCNPJ: TStringField
      Tag = 1
      FieldName = 'CNPJ'
      Origin = 'BD.CRMTRANSPORTADORA.CNPJ'
      FixedChar = True
      Size = 30
    end
    object qVisaoINSCRESTADUAL: TStringField
      Tag = 1
      DisplayLabel = 'IE'
      FieldName = 'INSCRESTADUAL'
      Origin = 'BD.CRMTRANSPORTADORA.INSCRESTADUAL'
      FixedChar = True
      Size = 30
    end
    object qVisaoDATACRIACAO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Cria'#231#227'o'
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMTRANSPORTADORA.DATACRIACAO'
    end
    object qVisaoUSUARIOCRIACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Cria'#231#227'o'
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMTRANSPORTADORA.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qVisaoDATAALTERACAO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMTRANSPORTADORA.DATAALTERACAO'
    end
    object qVisaoUSUARIOALTERACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMTRANSPORTADORA.USUARIOALTERACAO'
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
    AfterScroll = qEtdAfterScroll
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
      'FROM CRMTRANSPORTADORA'
      'WHERE CODCOLIGADA =:CODCOLIGADA'
      '      AND CODTRANSPORTADORA  = :CODTRANSPORTADORA ')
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
        DataType = ftFixedChar
        Name = 'CODTRANSPORTADORA'
        ParamType = ptUnknown
        Size = 31
      end>
    object qCadastroCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMTRANSPORTADORA.CODCOLIGADA'
    end
    object qCadastroCODTRANSPORTADORA: TStringField
      FieldName = 'CODTRANSPORTADORA'
      Origin = 'BD.CRMTRANSPORTADORA.CODTRANSPORTADORA'
      FixedChar = True
      Size = 30
    end
    object qCadastroNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMTRANSPORTADORA.NOME'
      FixedChar = True
      Size = 100
    end
    object qCadastroRUA: TStringField
      FieldName = 'RUA'
      Origin = 'BD.CRMTRANSPORTADORA.RUA'
      FixedChar = True
      Size = 100
    end
    object qCadastroNUMERO: TStringField
      FieldName = 'NUMERO'
      Origin = 'BD.CRMTRANSPORTADORA.NUMERO'
      FixedChar = True
      Size = 100
    end
    object qCadastroBAIRRO: TStringField
      FieldName = 'BAIRRO'
      Origin = 'BD.CRMTRANSPORTADORA.BAIRRO'
      FixedChar = True
      Size = 40
    end
    object qCadastroCEP: TStringField
      FieldName = 'CEP'
      Origin = 'BD.CRMTRANSPORTADORA.CEP'
      EditMask = '00000\-999;1;_'
      FixedChar = True
      Size = 18
    end
    object qCadastroCIDADE: TStringField
      FieldName = 'CIDADE'
      Origin = 'BD.CRMTRANSPORTADORA.CIDADE'
      FixedChar = True
      Size = 40
    end
    object qCadastroCODETD: TStringField
      FieldName = 'CODETD'
      Origin = 'BD.CRMTRANSPORTADORA.CODETD'
      FixedChar = True
      Size = 2
    end
    object qCadastroCPF: TStringField
      FieldName = 'CPF'
      Origin = 'BD.CRMTRANSPORTADORA.CPF'
      EditMask = '999\.999\.999\-99;1;_'
      FixedChar = True
      Size = 30
    end
    object qCadastroRG: TStringField
      FieldName = 'RG'
      Origin = 'BD.CRMTRANSPORTADORA.RG'
      FixedChar = True
      Size = 30
    end
    object qCadastroCNPJ: TStringField
      FieldName = 'CNPJ'
      Origin = 'BD.CRMTRANSPORTADORA.CNPJ'
      EditMask = '99\.999\.999\/9999\-99'
      FixedChar = True
      Size = 30
    end
    object qCadastroINSCRESTADUAL: TStringField
      FieldName = 'INSCRESTADUAL'
      Origin = 'BD.CRMTRANSPORTADORA.INSCRESTADUAL'
      FixedChar = True
      Size = 30
    end
    object qCadastroDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMTRANSPORTADORA.DATACRIACAO'
    end
    object qCadastroUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMTRANSPORTADORA.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qCadastroDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMTRANSPORTADORA.DATAALTERACAO'
    end
    object qCadastroUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMTRANSPORTADORA.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qCadastroCODTRA: TStringField
      FieldName = 'CODTRA'
      Origin = 'BD.CRMTRANSPORTADORA.CODTRA'
      FixedChar = True
      Size = 5
    end
    object qCadastroCODCFO: TStringField
      FieldName = 'CODCFO'
      Origin = 'BD.CRMTRANSPORTADORA.CODCFO'
      FixedChar = True
      Size = 25
    end
    object qCadastroCODCOLCFO: TSmallintField
      FieldName = 'CODCOLCFO'
      Origin = 'BD.CRMTRANSPORTADORA.CODCOLCFO'
    end
    object qCadastroCONTROLAFRETE: TStringField
      FieldName = 'CONTROLAFRETE'
      Origin = 'BD.CRMTRANSPORTADORA.CONTROLAFRETE'
      FixedChar = True
      Size = 1
    end
    object qCadastroCODCCUSTO: TStringField
      FieldName = 'CODCCUSTO'
      Origin = 'BD.CRMTRANSPORTADORA.CODCCUSTO'
      FixedChar = True
      Size = 25
    end
    object qCadastroCODCPG: TStringField
      FieldName = 'CODCPG'
      Origin = 'BD.CRMTRANSPORTADORA.CODCPG'
      FixedChar = True
      Size = 5
    end
  end
  object qVisaoVeiculo: TQuery
    AfterScroll = qVisaoVeiculoAfterScroll
    DatabaseName = 'BD'
    DataSource = dsVisao
    SQL.Strings = (
      
        'select A.CODCOLIGADA, A.CODTRANSPORTADORA, D.NOME NOMETRANSPORTA' +
        'DORA, C.IDVEICULO, C.DESCRICAO, C.PLACA'
      
        'from CRMVEICULOTRANSPORTADORA A, CRMVEICULO C, CRMTRANSPORTADORA' +
        ' D'
      'WHERE  A.IDVEICULO = C.IDVEICULO'
      'AND A.CODCOLIGADA = C.CODCOLIGADA'
      'AND A.CODTRANSPORTADORA = D.CODTRANSPORTADORA'
      'AND A.CODCOLIGADA = D.CODCOLIGADA'
      'AND A.CODCOLIGADA =:CODCOLIGADA'
      '      AND A.CODTRANSPORTADORA  = :CODTRANSPORTADORA ')
    Left = 48
    Top = 104
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftFixedChar
        Name = 'CODTRANSPORTADORA'
        ParamType = ptUnknown
        Size = 31
      end>
    object qVisaoVeiculoCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'C'#243'd. Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMVEICULOTRANSPORTADORA.CODCOLIGADA'
    end
    object qVisaoVeiculoCODTRANSPORTADORA: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.  Transportadora'
      FieldName = 'CODTRANSPORTADORA'
      Origin = 'BD.CRMVEICULOTRANSPORTADORA.CODTRANSPORTADORA'
      FixedChar = True
      Size = 30
    end
    object qVisaoVeiculoNOMETRANSPORTADORA: TStringField
      Tag = 1
      DisplayLabel = 'Nome Transportadora'
      FieldName = 'NOMETRANSPORTADORA'
      Origin = 'BD.CRMTRANSPORTADORA.NOME'
      FixedChar = True
      Size = 100
    end
    object qVisaoVeiculoIDVEICULO: TIntegerField
      Tag = 1
      DisplayLabel = 'Id. do Ve'#237'culo'
      FieldName = 'IDVEICULO'
      Origin = 'BD.CRMVEICULO.IDVEICULO'
    end
    object qVisaoVeiculoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o Ve'#237'culo'
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMVEICULO.DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qVisaoVeiculoPLACA: TStringField
      Tag = 1
      DisplayLabel = 'Placa'
      FieldName = 'PLACA'
      Origin = 'BD.CRMVEICULO.PLACA'
      FixedChar = True
      Size = 30
    end
  end
  object dsVisaoVeiculo: TDataSource
    DataSet = qVisaoVeiculo
    Left = 16
    Top = 104
  end
  object qVeiculo: TQuery
    AfterInsert = qCadastroAfterInsert
    AfterEdit = qCadastroAfterEdit
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT IDVEICULO, DESCRICAO, PLACA'
      'from  CRMVEICULO'
      'WHERE CODCOLIGADA =:CODCOLIGADA'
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
      ''
      ''
      ''
      '')
    Left = 224
    Top = 104
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qVeiculoIDVEICULO: TIntegerField
      FieldName = 'IDVEICULO'
      Origin = 'BD.CRMVEICULO.IDVEICULO'
    end
    object qVeiculoDESCRICAO: TStringField
      DisplayWidth = 20
      FieldName = 'DESCRICAO'
      Origin = 'BD.CRMVEICULO.DESCRICAO'
      FixedChar = True
      Size = 100
    end
    object qVeiculoPLACA: TStringField
      DisplayWidth = 10
      FieldName = 'PLACA'
      Origin = 'BD.CRMVEICULO.PLACA'
      FixedChar = True
      Size = 30
    end
  end
  object dsVeiculo: TDataSource
    DataSet = qVeiculo
    Left = 192
    Top = 104
  end
  object qTransportadora: TQuery
    AfterInsert = qCadastroAfterInsert
    AfterEdit = qCadastroAfterEdit
    DatabaseName = 'BD'
    DataSource = dsVisao
    SQL.Strings = (
      'SELECT CODTRANSPORTADORA, NOME'
      'from  CRMTRANSPORTADORA'
      'WHERE CODCOLIGADA =:CODCOLIGADA'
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
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 224
    Top = 144
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qTransportadoraCODTRANSPORTADORA: TStringField
      FieldName = 'CODTRANSPORTADORA'
      Origin = 'BD.CRMTRANSPORTADORA.CODTRANSPORTADORA'
      FixedChar = True
      Size = 30
    end
    object qTransportadoraNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMTRANSPORTADORA.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object dsTransportadora: TDataSource
    DataSet = qTransportadora
    Left = 192
    Top = 144
  end
  object qMotorista: TQuery
    AfterInsert = qCadastroAfterInsert
    AfterEdit = qCadastroAfterEdit
    DatabaseName = 'BD'
    DataSource = dsVisao
    SQL.Strings = (
      'SELECT CODMOTORISTA, NOME'
      'from  CRMMOTORISTA'
      'WHERE CODCOLIGADA =:CODCOLIGADA'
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
      ''
      ''
      ''
      ''
      ''
      ''
      '')
    Left = 224
    Top = 184
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end>
    object qMotoristaCODMOTORISTA: TStringField
      FieldName = 'CODMOTORISTA'
      Origin = 'BD.CRMMOTORISTA.CODMOTORISTA'
      FixedChar = True
      Size = 30
    end
    object qMotoristaNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.CRMMOTORISTA.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object dsMotorista: TDataSource
    DataSet = qMotorista
    Left = 192
    Top = 184
  end
  object qCadastroVeiculo: TQuery
    AfterInsert = qCadastroVeiculoAfterInsert
    AfterEdit = qCadastroVeiculoAfterEdit
    DatabaseName = 'BD'
    DataSource = dsVisaoVeiculo
    RequestLive = True
    SQL.Strings = (
      'SELECT * '
      'FROM CRMVEICULOTRANSPORTADORA'
      'WHERE CODCOLIGADA =:CODCOLIGADA'
      '      AND CODTRANSPORTADORA  = :CODTRANSPORTADORA '
      '      AND IDVEICULO = :IDVEICULO')
    Left = 48
    Top = 152
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftFixedChar
        Name = 'CODTRANSPORTADORA'
        ParamType = ptUnknown
        Size = 31
        Value = ''
      end
      item
        DataType = ftInteger
        Name = 'IDVEICULO'
        ParamType = ptUnknown
        Value = 0
      end>
    object qCadastroVeiculoCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMVEICULOTRANSPORTADORA.CODCOLIGADA'
    end
    object qCadastroVeiculoCODTRANSPORTADORA: TStringField
      FieldName = 'CODTRANSPORTADORA'
      Origin = 'BD.CRMVEICULOTRANSPORTADORA.CODTRANSPORTADORA'
      FixedChar = True
      Size = 30
    end
    object qCadastroVeiculoCODMOTORISTA: TStringField
      FieldName = 'CODMOTORISTA'
      Origin = 'BD.CRMVEICULOTRANSPORTADORA.CODMOTORISTA'
      FixedChar = True
      Size = 30
    end
    object qCadastroVeiculoDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMVEICULOTRANSPORTADORA.DATACRIACAO'
    end
    object qCadastroVeiculoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMVEICULOTRANSPORTADORA.USUARIOCRIACAO'
      FixedChar = True
      Size = 30
    end
    object qCadastroVeiculoDATAALTERACAO: TDateTimeField
      FieldName = 'DATAALTERACAO'
      Origin = 'BD.CRMVEICULOTRANSPORTADORA.DATAALTERACAO'
    end
    object qCadastroVeiculoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.CRMVEICULOTRANSPORTADORA.USUARIOALTERACAO'
      FixedChar = True
      Size = 30
    end
    object qCadastroVeiculoIDVEICULO: TIntegerField
      FieldName = 'IDVEICULO'
      Origin = 'BD.CRMVEICULOTRANSPORTADORA.IDVEICULO'
    end
    object qCadastroVeiculoCODFILIAL: TIntegerField
      FieldName = 'CODFILIAL'
      Origin = 'BD.CRMVEICULOTRANSPORTADORA.CODFILIAL'
    end
  end
  object dsCadastroVeiculo: TDataSource
    DataSet = qCadastroVeiculo
    Left = 16
    Top = 152
  end
  object qMunicipio: TQuery
    DatabaseName = 'BD'
    DataSource = dsEtd
    SQL.Strings = (
      'SELECT CODMUNICIPIO, NOMEMUNICIPIO '
      'FROM GMUNICIPIO '
      'WHERE CODETDMUNICIPIO = :CODETD'
      ''
      ''
      'ORDER BY NOMEMUNICIPIO')
    Left = 48
    Top = 200
    ParamData = <
      item
        DataType = ftFixedChar
        Name = 'CODETD'
        ParamType = ptUnknown
        Size = 3
      end>
    object qMunicipioCODMUNICIPIO: TStringField
      FieldName = 'CODMUNICIPIO'
      Origin = 'BD.GMUNICIPIO.CODMUNICIPIO'
      FixedChar = True
    end
    object qMunicipioNOMEMUNICIPIO: TStringField
      FieldName = 'NOMEMUNICIPIO'
      Origin = 'BD.GMUNICIPIO.NOMEMUNICIPIO'
      FixedChar = True
      Size = 32
    end
  end
  object dsMunicipio: TDataSource
    DataSet = qMunicipio
    Left = 16
    Top = 200
  end
end
