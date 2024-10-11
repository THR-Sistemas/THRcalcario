object dmResumoVendas: TdmResumoVendas
  OldCreateOrder = False
  Left = 1295
  Top = 458
  Height = 249
  Width = 215
  object qVisaoResumo: TQuery
    BeforeOpen = qVisaoResumoBeforeOpen
    AfterScroll = qVisaoResumoAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      
        'SELECT *, ( ( ( VALORDENTRO  ) /ISNULL( CASE WHEN (VALORDENTRO+V' +
        'ALORFORA) = 0 THEN 1 ELSE (VALORDENTRO+VALORFORA) END , 1 ) )*10' +
        '0) PERCENTUAL, '
      
        '( SELECT MAX( PERCENTUALCLIENTE ) FROM CRMINDEX WHERE CODCOLIGAD' +
        'A =  :P_CODCOLIGADA  AND CODCFO = X.CODCFO ) PERCENTUALCLIENTE'
      
        'FROM( SELECT FCFO.CODCOLIGADA, FCFO.CODCFO, FCFO.NOME, FCFO.NOME' +
        'FANTASIA, FCFO.RUA, FCFO.NUMERO, FCFO.CIDADE, FCFO.CEP,'
      'FCFO.BAIRRO, FCFO.TELEFONE, FCFO.TELEX,  '
      
        '( SELECT ISNULL( SUM( MOVDENTRO.VALORLIQUIDO ), 0 ) FROM  CRMPAR' +
        'AMETROS, TMOV MOVDENTRO WHERE CRMPARAMETROS.CODCOLIGADA = :P_COD' +
        'COLIGADA AND MOVDENTRO.DATAEMISSAO >= :P_DATAEMISSAOINI  AND MOV' +
        'DENTRO.DATAEMISSAO <= :P_DATAEMISSAOFIM'
      
        ' AND MOVDENTRO.CODCFO = FCFO.CODCFO   AND MOVDENTRO.CODCOLCFO = ' +
        'FCFO.CODCOLIGADA   AND MOVDENTRO.CODTMV = CRMPARAMETROS.CODTMVMA' +
        'E AND MOVDENTRO.STATUS <> '#39'C'#39'  ) VALORDENTRO , '
      
        '( SELECT ISNULL( SUM( MOVFORA.VALORLIQUIDO ), 0)   FROM TMOV MOV' +
        'FORA , CRMPARAMETROS  WHERE CRMPARAMETROS.CODCOLIGADA = :P_CODCO' +
        'LIGADA AND MOVFORA.DATAEMISSAO >= :P_DATAEMISSAOINI  AND MOVFORA' +
        '.DATAEMISSAO <=  :P_DATAEMISSAOFIM'
      '  AND MOVFORA.CODCFO = FCFO.CODCFO '
      '  AND MOVFORA.CODCOLCFO = FCFO.CODCOLIGADA '
      
        '  AND MOVFORA.CODTMV = CRMPARAMETROS.CODTMVCLASSE AND MOVFORA.ST' +
        'ATUS <> '#39'C'#39' ) VALORFORA,'
      '( SELECT ISNULL( SUM( CRMMOVIMENTO.VALORLIQUIDO ), 0 ) '
      '  FROM CRMMOVIMENTO '
      '  WHERE CODCOLIGADA = :P_CODCOLIGADA '
      '  AND CODCFO = FCFO.CODCFO '
      '  AND CODCOLCFO = FCFO.CODCOLIGADA '
      '  AND CRMMOVIMENTO.STATUS = '#39'P'#39' ) VRPEDIDOS'
      'FROM FCFO'
      
        'WHERE ( FCFO.CODCOLIGADA = :P_CODCOLIGADA  OR FCFO.CODCOLIGADA =' +
        ' 0 )'
      ''
      
        'GROUP BY FCFO.CODCFO, FCFO.NOME, FCFO.NOMEFANTASIA, FCFO.RUA, FC' +
        'FO.NUMERO, FCFO.CIDADE, FCFO.CEP, '
      'FCFO.BAIRRO, FCFO.TELEFONE, FCFO.TELEX, FCFO.CODCOLIGADA )X'
      'WHERE ( VALORDENTRO > 0 OR VALORFORA > 0 OR VRPEDIDOS > 0 )'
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
      ''
      ''
      '')
    Left = 24
    Top = 16
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAEMISSAOINI'
        ParamType = ptUnknown
        Value = 0d
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAEMISSAOFIM'
        ParamType = ptUnknown
        Value = 0d
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAEMISSAOINI'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAEMISSAOFIM'
        ParamType = ptUnknown
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptUnknown
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptUnknown
      end>
    object qVisaoResumoCODCFO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qVisaoResumoNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qVisaoResumoNOMEFANTASIA: TStringField
      Tag = 1
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
    object qVisaoResumoRUA: TStringField
      Tag = 1
      DisplayLabel = 'Rua'
      FieldName = 'RUA'
      FixedChar = True
      Size = 100
    end
    object qVisaoResumoNUMERO: TStringField
      Tag = 1
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NUMERO'
      FixedChar = True
      Size = 8
    end
    object qVisaoResumoCIDADE: TStringField
      Tag = 1
      DisplayLabel = 'Cidade'
      FieldName = 'CIDADE'
      FixedChar = True
      Size = 32
    end
    object qVisaoResumoCEP: TStringField
      Tag = 1
      FieldName = 'CEP'
      FixedChar = True
      Size = 9
    end
    object qVisaoResumoBAIRRO: TStringField
      Tag = 1
      DisplayLabel = 'Bairro'
      FieldName = 'BAIRRO'
      FixedChar = True
      Size = 80
    end
    object qVisaoResumoTELEFONE: TStringField
      Tag = 1
      DisplayLabel = 'Telefone'
      FieldName = 'TELEFONE'
      FixedChar = True
      Size = 15
    end
    object qVisaoResumoTELEX: TStringField
      Tag = 1
      DisplayLabel = 'Celular'
      FieldName = 'TELEX'
      FixedChar = True
      Size = 15
    end
    object qVisaoResumoVALORDENTRO: TFloatField
      Tag = 1
      DisplayLabel = 'Valor Faturado'
      FieldName = 'VALORDENTRO'
      DisplayFormat = '##,###,###0.00'
    end
    object qVisaoResumoVALORFORA: TFloatField
      Tag = 1
      DisplayLabel = 'Valor N'#227'o Faturado'
      FieldName = 'VALORFORA'
      DisplayFormat = '##,###,###0.00'
    end
    object qVisaoResumoVRPEDIDOS: TFloatField
      Tag = 1
      DisplayLabel = 'Vr. Pedidos Aprovados'
      FieldName = 'VRPEDIDOS'
      DisplayFormat = '##,###,###0.00'
    end
    object qVisaoResumoCODCOLIGADA: TSmallintField
      Tag = 1
      FieldName = 'CODCOLIGADA'
    end
    object qVisaoResumoPERCENTUAL: TFloatField
      Tag = 1
      DisplayLabel = 'Percentual Efetivo'
      FieldName = 'PERCENTUAL'
      DisplayFormat = '##,###,###0.00'
    end
    object qVisaoResumoPERCENTUALCLIENTE: TFloatField
      Tag = 1
      DisplayLabel = 'Percentula Cliente'
      FieldName = 'PERCENTUALCLIENTE'
      DisplayFormat = '##,###,###0.00'
    end
  end
  object dsVisaoResumo: TDataSource
    DataSet = qVisaoResumo
    Left = 64
    Top = 16
  end
  object qryDireita: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      
        'SELECT FCFO.CODCFO, FCFO.NOME, FCFO.NOMEFANTASIA, FCFO.RUA, FCFO' +
        '.NUMERO, FCFO.CIDADE, FCFO.CEP,'
      
        'FCFO.BAIRRO, FCFO.TELEFONE, FCFO.TELEX,  MOVDENTRO.VALORLIQUIDO ' +
        ' VALORDENTRO, MOVDENTRO.NUMEROMOV, MOVDENTRO.IDMOV, MOVDENTRO.CO' +
        'DTMV, MOVDENTRO.PLACA'
      'FROM FCFO, CRMPARAMETROS, TMOV MOVDENTRO'
      
        'WHERE ( FCFO.CODCOLIGADA = :P_CODCOLIGADA OR FCFO.CODCOLIGADA = ' +
        '0 )'
      'AND CRMPARAMETROS.CODCOLIGADA = :P_CODCOLIGADA'
      'AND MOVDENTRO.DATAEMISSAO >= :P_DATAEMISSAOINI'
      'AND MOVDENTRO.DATAEMISSAO <= :P_DATAEMISSAOFIM'
      'AND MOVDENTRO.CODCFO =* FCFO.CODCFO '
      'AND MOVDENTRO.CODCOLCFO =* FCFO.CODCOLIGADA '
      'AND MOVDENTRO.CODTMV = CRMPARAMETROS.CODTMVMAE'
      'AND FCFO.CODCFO = :CODCFO'
      'AND MOVDENTRO.STATUS <> '#39'C'#39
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
    Left = 24
    Top = 64
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAEMISSAOINI'
        ParamType = ptUnknown
        Value = 0d
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAEMISSAOFIM'
        ParamType = ptUnknown
        Value = 0d
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptUnknown
        Value = ''
      end>
    object qryDireitaCODCFO: TStringField
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qryDireitaNOME: TStringField
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qryDireitaNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
    object qryDireitaRUA: TStringField
      FieldName = 'RUA'
      FixedChar = True
      Size = 100
    end
    object qryDireitaNUMERO: TStringField
      FieldName = 'NUMERO'
      FixedChar = True
      Size = 8
    end
    object qryDireitaCIDADE: TStringField
      FieldName = 'CIDADE'
      FixedChar = True
      Size = 32
    end
    object qryDireitaCEP: TStringField
      FieldName = 'CEP'
      FixedChar = True
      Size = 9
    end
    object qryDireitaBAIRRO: TStringField
      FieldName = 'BAIRRO'
      FixedChar = True
      Size = 80
    end
    object qryDireitaTELEFONE: TStringField
      FieldName = 'TELEFONE'
      FixedChar = True
      Size = 15
    end
    object qryDireitaTELEX: TStringField
      FieldName = 'TELEX'
      FixedChar = True
      Size = 15
    end
    object qryDireitaVALORDENTRO: TFloatField
      DisplayLabel = 'Vr. Movimento'
      FieldName = 'VALORDENTRO'
      DisplayFormat = '##,###,###0.00'
    end
    object qryDireitaNUMEROMOV: TStringField
      DisplayLabel = 'n.'#186' Movimento'
      FieldName = 'NUMEROMOV'
      FixedChar = True
      Size = 35
    end
    object qryDireitaIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
    object qryDireitaCODTMV: TStringField
      DisplayLabel = 'Tipo Movimento'
      FieldName = 'CODTMV'
      FixedChar = True
      Size = 10
    end
    object qryDireitaPLACA: TStringField
      FieldName = 'PLACA'
      FixedChar = True
      Size = 10
    end
  end
  object dtsDireita: TDataSource
    DataSet = qryDireita
    Left = 64
    Top = 64
  end
  object qryEsquerda: TQuery
    AfterOpen = qryEsquerdaAfterOpen
    AfterScroll = qryEsquerdaAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      
        'SELECT FCFO.CODCFO, FCFO.NOME, FCFO.NOMEFANTASIA, FCFO.RUA, FCFO' +
        '.NUMERO, FCFO.CIDADE, FCFO.CEP,'
      
        'FCFO.BAIRRO, FCFO.TELEFONE, FCFO.TELEX,  MOVFORA.VALORLIQUIDO VA' +
        'LORFORA, MOVFORA.NUMEROMOV, MOVFORA.IDMOV, MOVFORA.CODTMV, MOVFO' +
        'RA.PLACA, MOVFORA.CODFILIAL'
      'FROM FCFO, CRMPARAMETROS, TMOV MOVFORA'
      
        'WHERE ( FCFO.CODCOLIGADA = :P_CODCOLIGADA OR FCFO.CODCOLIGADA = ' +
        '0 )'
      'AND CRMPARAMETROS.CODCOLIGADA = :P_CODCOLIGADA'
      'AND MOVFORA.DATAEMISSAO >= :P_DATAEMISSAOINI'
      'AND MOVFORA.DATAEMISSAO <= :P_DATAEMISSAOFIM'
      'AND MOVFORA.CODCFO =* FCFO.CODCFO '
      'AND MOVFORA.CODCOLCFO =* FCFO.CODCOLIGADA '
      'AND MOVFORA.CODTMV = CRMPARAMETROS.CODTMVCLASSE '
      'AND FCFO.CODCFO = :CODCFO'
      'AND MOVFORA.STATUS <> '#39'C'#39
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
    Left = 24
    Top = 112
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptUnknown
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAEMISSAOINI'
        ParamType = ptUnknown
        Value = 0d
      end
      item
        DataType = ftDateTime
        Name = 'P_DATAEMISSAOFIM'
        ParamType = ptUnknown
        Value = 0d
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptUnknown
        Value = ''
      end>
    object qryEsquerdaCODCFO: TStringField
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qryEsquerdaNOME: TStringField
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qryEsquerdaNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
    object qryEsquerdaRUA: TStringField
      FieldName = 'RUA'
      FixedChar = True
      Size = 100
    end
    object qryEsquerdaNUMERO: TStringField
      FieldName = 'NUMERO'
      FixedChar = True
      Size = 8
    end
    object qryEsquerdaCIDADE: TStringField
      FieldName = 'CIDADE'
      FixedChar = True
      Size = 32
    end
    object qryEsquerdaCEP: TStringField
      FieldName = 'CEP'
      FixedChar = True
      Size = 9
    end
    object qryEsquerdaBAIRRO: TStringField
      FieldName = 'BAIRRO'
      FixedChar = True
      Size = 80
    end
    object qryEsquerdaTELEFONE: TStringField
      FieldName = 'TELEFONE'
      FixedChar = True
      Size = 15
    end
    object qryEsquerdaTELEX: TStringField
      FieldName = 'TELEX'
      FixedChar = True
      Size = 15
    end
    object qryEsquerdaVALORFORA: TFloatField
      DisplayLabel = 'Vr. Movimento'
      FieldName = 'VALORFORA'
      DisplayFormat = '##,###,###0.00'
    end
    object qryEsquerdaNUMEROMOV: TStringField
      DisplayLabel = 'n.'#186' Movimento'
      FieldName = 'NUMEROMOV'
      FixedChar = True
      Size = 35
    end
    object qryEsquerdaIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
    object qryEsquerdaCODTMV: TStringField
      DisplayLabel = 'Tipo Movimento'
      FieldName = 'CODTMV'
      FixedChar = True
      Size = 10
    end
    object qryEsquerdaPLACA: TStringField
      FieldName = 'PLACA'
      FixedChar = True
      Size = 10
    end
    object qryEsquerdaCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
    end
  end
  object dtsEsquerda: TDataSource
    DataSet = qryEsquerda
    Left = 64
    Top = 112
  end
  object qryBaixo: TQuery
    DatabaseName = 'BD'
    DataSource = dtsEsquerda
    SQL.Strings = (
      
        'SELECT PMOV.IDMOV, PMOV.NSEQITMMOV, PROD.CODIGOPRD, PROD.NOMEFAN' +
        'TASIA DESCRICAO,'
      'PMOV.QUANTIDADE'
      'FROM TPRD PROD, TITMMOV PMOV'
      'WHERE PMOV.CODCOLIGADA = :CODCOLIGADA'
      'AND PMOV.CODCOLIGADA = PROD.CODCOLIGADA'
      'AND PMOV.IDPRD  = PROD.IDPRD'
      'AND PMOV.IDMOV = :IDMOV'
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
      ''
      ''
      '')
    Left = 24
    Top = 152
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptUnknown
        Size = 4
      end>
    object qryBaixoIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Origin = 'BD.TITMMOV.IDMOV'
    end
    object qryBaixoNSEQITMMOV: TIntegerField
      FieldName = 'NSEQITMMOV'
      Origin = 'BD.TITMMOV.NSEQITMMOV'
    end
    object qryBaixoCODIGOPRD: TStringField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      Origin = 'BD.TPRD.CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qryBaixoDESCRICAO: TStringField
      DisplayLabel = 'Descr.'
      FieldName = 'DESCRICAO'
      Origin = 'BD.TPRD.NOMEFANTASIA'
      FixedChar = True
      Size = 100
    end
    object qryBaixoQUANTIDADE: TFloatField
      DisplayLabel = 'Quantidade'
      FieldName = 'QUANTIDADE'
      Origin = 'BD.TITMMOV.QUANTIDADE'
      DisplayFormat = '##,###,###0.00'
    end
  end
  object dtsBaixo: TDataSource
    DataSet = qryBaixo
    Left = 64
    Top = 152
  end
end
