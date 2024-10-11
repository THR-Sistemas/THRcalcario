object dmIntegracao: TdmIntegracao
  OldCreateOrder = False
  Left = 41
  Top = 65511
  Height = 757
  Width = 1283
  object cdsTMOV: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTMOV'
    Left = 60
    Top = 65523
  end
  object dspTMOV: TDataSetProvider
    DataSet = qTMOV
    Left = 205
    Top = 65523
  end
  object qTMOV: TQuery
    DatabaseName = 'BD'
    Left = 344
    Top = 65523
  end
  object cdsTMOVCOMPL: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTMOVCOMPL'
    Left = 132
    Top = 65535
  end
  object dspTMOVCOMPL: TDataSetProvider
    DataSet = qTMOVCOMPL
    Left = 277
    Top = 65535
  end
  object qTMOVCOMPL: TQuery
    DatabaseName = 'BD'
    Left = 416
    Top = 65535
  end
  object cdsTMOVFISCAL: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTMOVFISCAL'
    Left = 60
    Top = 67
  end
  object dspTMOVFISCAL: TDataSetProvider
    DataSet = qTMOVFISCAL
    Left = 205
    Top = 67
  end
  object qTMOVFISCAL: TQuery
    DatabaseName = 'BD'
    Left = 344
    Top = 67
  end
  object cdsTTRBMOV: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTTRBMOV'
    Left = 132
    Top = 95
  end
  object dspTTRBMOV: TDataSetProvider
    DataSet = qTTRBMOV
    Left = 277
    Top = 95
  end
  object qTTRBMOV: TQuery
    DatabaseName = 'BD'
    Left = 416
    Top = 95
  end
  object cdsTITMMOV: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTITMMOV'
    Left = 60
    Top = 115
  end
  object dspTITMMOV: TDataSetProvider
    DataSet = qTITMMOV
    Left = 205
    Top = 115
  end
  object qTITMMOV: TQuery
    DatabaseName = 'BD'
    Left = 344
    Top = 115
  end
  object cdsTITMMOVCOMPL: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTITMMOVCOMPL'
    Left = 132
    Top = 143
  end
  object dspTITMMOVCOMPL: TDataSetProvider
    DataSet = qTITMMOVCOMPL
    Left = 277
    Top = 143
  end
  object qTITMMOVCOMPL: TQuery
    DatabaseName = 'BD'
    Left = 416
    Top = 143
  end
  object cdsTITMMOVHISTORICO: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTITMMOVHISTORICO'
    Left = 60
    Top = 163
  end
  object dspTITMMOVHISTORICO: TDataSetProvider
    DataSet = qTITMMOVHISTORICO
    Left = 205
    Top = 163
  end
  object qTITMMOVHISTORICO: TQuery
    DatabaseName = 'BD'
    Left = 344
    Top = 163
  end
  object cdsTITMMOVFISCAL: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTITMMOVFISCAL'
    Left = 132
    Top = 199
  end
  object dspTITMMOVFISCAL: TDataSetProvider
    DataSet = qTITMMOVFISCAL
    Left = 277
    Top = 199
  end
  object qTITMMOVFISCAL: TQuery
    DatabaseName = 'BD'
    Left = 416
    Top = 199
  end
  object cdsTITMMOVRATCCU: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTITMMOVRATCCU'
    Left = 60
    Top = 214
  end
  object dspTITMMOVRATCCU: TDataSetProvider
    DataSet = qTITMMOVRATCCU
    Left = 205
    Top = 214
  end
  object qTITMMOVRATCCU: TQuery
    DatabaseName = 'BD'
    Left = 344
    Top = 214
  end
  object cdsTNFEESTADUAL: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTNFEESTADUAL'
    Left = 132
    Top = 249
  end
  object dspTNFEESTADUAL: TDataSetProvider
    DataSet = qTNFEESTADUAL
    Left = 277
    Top = 249
  end
  object qTNFEESTADUAL: TQuery
    DatabaseName = 'BD'
    Left = 416
    Top = 249
  end
  object cdsTNFEESTADUALEVENT: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTNFEESTADUALEVENT'
    Left = 60
    Top = 269
  end
  object dspTNFEESTADUALEVENT: TDataSetProvider
    DataSet = qTNFEESTADUALEVENT
    Left = 205
    Top = 269
  end
  object qTNFEESTADUALEVENT: TQuery
    DatabaseName = 'BD'
    Left = 344
    Top = 269
  end
  object cdsTNFEESTADUALHIST: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTNFEESTADUALHIST'
    Left = 132
    Top = 305
  end
  object dspTNFEESTADUALHIST: TDataSetProvider
    DataSet = qTNFEESTADUALHIST
    Left = 277
    Top = 305
  end
  object qTNFEESTADUALHIST: TQuery
    DatabaseName = 'BD'
    Left = 416
    Top = 305
  end
  object idafIntegracao: TIdAntiFreeze
    Left = 1146
    Top = 224
  end
  object ftpIntegracao: TIdFTP
    MaxLineAction = maException
    ReadTimeout = 0
    ProxySettings.ProxyType = fpcmNone
    ProxySettings.Port = 0
    Left = 1048
    Top = 224
  end
  object cdsTMOV2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTMOV2'
    Left = 536
    Top = 65523
  end
  object dspTMOV2: TDataSetProvider
    DataSet = qTMOV2
    OnUpdateError = dspTMOV2UpdateError
    Left = 683
    Top = 65523
  end
  object qTMOV2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TMOV '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDMOV = :IDMOV')
    Left = 827
    Top = 65523
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
  end
  object cdsTMOVCOMPL2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTMOVCOMPL2'
    Left = 608
    Top = 65535
  end
  object dspTMOVCOMPL2: TDataSetProvider
    DataSet = qTMOVCOMPL2
    OnUpdateError = dspTMOVCOMPL2UpdateError
    Left = 755
    Top = 65535
  end
  object qTMOVCOMPL2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TMOVCOMPL '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDMOV = :IDMOV')
    Left = 899
    Top = 65535
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
  end
  object cdsTMOVFISCAL2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTMOVFISCAL2'
    Left = 536
    Top = 67
  end
  object dspTMOVFISCAL2: TDataSetProvider
    DataSet = qTMOVFISCAL2
    OnUpdateError = dspTMOVFISCAL2UpdateError
    Left = 683
    Top = 67
  end
  object qTMOVFISCAL2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TMOVFISCAL '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDMOV = :IDMOV'
      '')
    Left = 827
    Top = 67
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
  end
  object cdsTTRBMOV2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTTRBMOV2'
    Left = 608
    Top = 95
  end
  object dspTTRBMOV2: TDataSetProvider
    DataSet = qTTRBMOV2
    OnUpdateError = dspTTRBMOV2UpdateError
    Left = 755
    Top = 95
  end
  object qTTRBMOV2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TTRBMOV '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDMOV = :IDMOV')
    Left = 899
    Top = 95
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
  end
  object cdsTITMMOV2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTITMMOV2'
    Left = 536
    Top = 115
  end
  object dspTITMMOV2: TDataSetProvider
    DataSet = qTITMMOV2
    OnUpdateError = dspTITMMOV2UpdateError
    Left = 683
    Top = 115
  end
  object qTITMMOV2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TITMMOV '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDMOV = :IDMOV')
    Left = 827
    Top = 115
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
  end
  object cdsTITMMOVCOMPL2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTITMMOVCOMPL2'
    Left = 608
    Top = 143
  end
  object dspTITMMOVCOMPL2: TDataSetProvider
    DataSet = qTITMMOVCOMPL2
    OnUpdateError = dspTITMMOVCOMPL2UpdateError
    Left = 755
    Top = 143
  end
  object qTITMMOVCOMPL2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TITMMOVCOMPL'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDMOV = :IDMOV'
      '')
    Left = 899
    Top = 143
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
  end
  object cdsTITMMOVHISTORICO2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTITMMOVHISTORICO2'
    Left = 536
    Top = 163
  end
  object dspTITMMOVHISTORICO2: TDataSetProvider
    DataSet = qTITMMOVHISTORICO2
    OnUpdateError = dspTITMMOVHISTORICO2UpdateError
    Left = 683
    Top = 163
  end
  object qTITMMOVHISTORICO2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TITMMOVHISTORICO '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDMOV = :IDMOV'
      '')
    Left = 827
    Top = 163
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
  end
  object cdsTITMMOVFISCAL2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTITMMOVFISCAL2'
    Left = 608
    Top = 199
  end
  object dspTITMMOVFISCAL2: TDataSetProvider
    DataSet = qTITMMOVFISCAL2
    OnUpdateError = dspTITMMOVFISCAL2UpdateError
    Left = 755
    Top = 199
  end
  object qTITMMOVFISCAL2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TITMMOVFISCAL '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDMOV = :IDMOV'
      '')
    Left = 899
    Top = 199
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
  end
  object cdsTITMMOVRATCCU2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTITMMOVRATCCU2'
    Left = 536
    Top = 214
  end
  object dspTITMMOVRATCCU2: TDataSetProvider
    DataSet = qTITMMOVRATCCU2
    OnUpdateError = dspTITMMOVRATCCU2UpdateError
    Left = 683
    Top = 214
  end
  object qTITMMOVRATCCU2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TITMMOVRATCCU '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDMOV = :IDMOV'
      '')
    Left = 827
    Top = 214
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
  end
  object cdsTNFEESTADUAL2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTNFEESTADUAL2'
    Left = 608
    Top = 249
  end
  object dspTNFEESTADUAL2: TDataSetProvider
    DataSet = qTNFEESTADUAL2
    OnUpdateError = dspTNFEESTADUAL2UpdateError
    Left = 755
    Top = 249
  end
  object qTNFEESTADUAL2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TNFEESTADUAL '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDMOV = :IDMOV'
      '')
    Left = 899
    Top = 249
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
  end
  object cdsTNFEESTADUALEVENT2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTNFEESTADUALEVENT2'
    Left = 536
    Top = 269
  end
  object dspTNFEESTADUALEVENT2: TDataSetProvider
    DataSet = qTNFEESTADUALEVENT2
    OnUpdateError = dspTNFEESTADUALEVENT2UpdateError
    Left = 683
    Top = 269
  end
  object qTNFEESTADUALEVENT2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TNFEESTADUALEVENT '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDMOV = :IDMOV'
      ''
      '')
    Left = 827
    Top = 269
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
  end
  object cdsTNFEESTADUALHIST2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTNFEESTADUALHIST2'
    Left = 608
    Top = 305
  end
  object dspTNFEESTADUALHIST2: TDataSetProvider
    DataSet = qTNFEESTADUALHIST2
    OnUpdateError = dspTNFEESTADUALHIST2UpdateError
    Left = 755
    Top = 305
  end
  object qTNFEESTADUALHIST2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TNFEESTADUALHIST '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDMOV = :IDMOV'
      ''
      '')
    Left = 899
    Top = 305
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
  end
  object cdsIntegracao: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspIntegracao'
    Left = 1018
    Top = 90
  end
  object dspIntegracao: TDataSetProvider
    DataSet = qIntegracao
    OnUpdateError = dspIntegracaoUpdateError
    Left = 1114
    Top = 90
  end
  object qIntegracao: TQuery
    DatabaseName = 'BD'
    Left = 1210
    Top = 90
  end
  object cdsIntegracao2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspIntegracao2'
    Left = 1018
    Top = 146
  end
  object dspIntegracao2: TDataSetProvider
    DataSet = qIntegracao2
    OnUpdateError = dspIntegracao2UpdateError
    Left = 1114
    Top = 146
  end
  object qIntegracao2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMINTEGRACAOFILIAL '
      'WHERE CODCOLIGADAORIGEM = :CODCOLIGADAORIGEM'
      '       AND CODFILIALORIGEM = :CODFILIALORIGEM'
      '       AND IDMOVORIGEM = :IDMOVORIGEM')
    Left = 1210
    Top = 146
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADAORIGEM'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIALORIGEM'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOVORIGEM'
        ParamType = ptInput
      end>
  end
  object qAux: TQuery
    DatabaseName = 'BD'
    Left = 1049
    Top = 287
  end
  object qParametrosIntegracao: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM CRMPARAMETROS'
      'WHERE CODCOLIGADA =:P_CODCOLIGADA')
    Left = 1145
    Top = 287
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
  end
  object cdsFCFO: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFCFO'
    Left = 60
    Top = 324
  end
  object dspFCFO: TDataSetProvider
    DataSet = qFCFO
    Left = 205
    Top = 324
  end
  object qFCFO: TQuery
    DatabaseName = 'BD'
    Left = 344
    Top = 324
  end
  object cdsFCFOCOMPL: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFCFOCOMPL'
    Left = 132
    Top = 352
  end
  object dspFCFOCOMPL: TDataSetProvider
    DataSet = qFCFOCOMPL
    Left = 277
    Top = 352
  end
  object qFCFOCOMPL: TQuery
    DatabaseName = 'BD'
    Left = 416
    Top = 352
  end
  object cdsFCFOCONT: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFCFOCONT'
    Left = 60
    Top = 380
  end
  object dspFCFOCONT: TDataSetProvider
    DataSet = qFCFOCONT
    Left = 205
    Top = 380
  end
  object qFCFOCONT: TQuery
    DatabaseName = 'BD'
    Left = 344
    Top = 380
  end
  object cdsFCFOCONTATO: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFCFOCONTATO'
    Left = 132
    Top = 400
  end
  object dspFCFOCONTATO: TDataSetProvider
    DataSet = qFCFOCONTATO
    Left = 277
    Top = 400
  end
  object qFCFOCONTATO: TQuery
    DatabaseName = 'BD'
    Left = 416
    Top = 400
  end
  object cdsFCFOCONTATOCOMPL: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFCFOCONTATOCOMPL'
    Left = 60
    Top = 427
  end
  object dspFCFOCONTATOCOMPL: TDataSetProvider
    DataSet = qFCFOCONTATOCOMPL
    Left = 205
    Top = 427
  end
  object qFCFOCONTATOCOMPL: TQuery
    DatabaseName = 'BD'
    Left = 344
    Top = 427
  end
  object cdsFCFODEF: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFCFODEF'
    Left = 132
    Top = 455
  end
  object dspFCFODEF: TDataSetProvider
    DataSet = qFCFODEF
    Left = 277
    Top = 455
  end
  object qFCFODEF: TQuery
    DatabaseName = 'BD'
    Left = 416
    Top = 455
  end
  object cdsFCFOHISTORICO: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFCFOHISTORICO'
    Left = 60
    Top = 483
  end
  object dspFCFOHISTORICO: TDataSetProvider
    DataSet = qFCFOHISTORICO
    Left = 205
    Top = 483
  end
  object qFCFOHISTORICO: TQuery
    DatabaseName = 'BD'
    Left = 344
    Top = 483
  end
  object cdsFCFO2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFCFO2'
    Left = 536
    Top = 324
  end
  object dspFCFO2: TDataSetProvider
    DataSet = qFCFO2
    UpdateMode = upWhereKeyOnly
    OnUpdateError = dspFCFO2UpdateError
    Left = 683
    Top = 324
  end
  object qFCFO2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM FCFO'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND CODCFO = :CODCFO'
      '')
    Left = 827
    Top = 324
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end>
  end
  object cdsFCFOCOMPL2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFCFOCOMPL2'
    Left = 608
    Top = 352
  end
  object dspFCFOCOMPL2: TDataSetProvider
    DataSet = qFCFOCOMPL2
    OnUpdateError = dspFCFOCOMPL2UpdateError
    Left = 755
    Top = 352
  end
  object qFCFOCOMPL2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM FCFOCOMPL'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND CODCFO = :CODCFO'
      '')
    Left = 899
    Top = 352
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end>
  end
  object cdsFCFOCONT2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFCFOCONT2'
    Left = 536
    Top = 380
  end
  object dspFCFOCONT2: TDataSetProvider
    DataSet = qFCFOCONT2
    OnUpdateError = dspFCFOCONT2UpdateError
    Left = 683
    Top = 380
  end
  object qFCFOCONT2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM FCFOCONT '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND CODCFO = :CODCFO'
      '    AND IDCFOCONT = :IDCFOCONT')
    Left = 827
    Top = 380
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCFOCONT'
        ParamType = ptInput
      end>
  end
  object cdsFCFOCONTATO2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFCFOCONTATO2'
    Left = 608
    Top = 400
  end
  object dspFCFOCONTATO2: TDataSetProvider
    DataSet = qFCFOCONTATO2
    OnUpdateError = dspFCFOCONTATO2UpdateError
    Left = 755
    Top = 400
  end
  object qFCFOCONTATO2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM FCFOCONTATO '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND CODCFO = :CODCFO'
      '    AND IDCONTATO = :IDCONTATO')
    Left = 899
    Top = 400
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCONTATO'
        ParamType = ptInput
      end>
  end
  object cdsFCFOCONTATOCOMPL2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFCFOCONTATOCOMPL2'
    Left = 536
    Top = 427
  end
  object dspFCFOCONTATOCOMPL2: TDataSetProvider
    DataSet = qFCFOCONTATOCOMPL2
    OnUpdateError = dspFCFOCONTATOCOMPL2UpdateError
    Left = 683
    Top = 427
  end
  object qFCFOCONTATOCOMPL2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM FCFOCONTATOCOMPL '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND CODCFO = :CODCFO'
      '    AND IDCONTATO = :IDCONTATO')
    Left = 827
    Top = 427
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'CODCFO'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'IDCONTATO'
        ParamType = ptInput
      end>
  end
  object cdsFCFODEF2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFCFODEF2'
    Left = 608
    Top = 455
  end
  object dspFCFODEF2: TDataSetProvider
    DataSet = qFCFODEF2
    OnUpdateError = dspFCFODEF2UpdateError
    Left = 755
    Top = 455
  end
  object qFCFODEF2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM FCFODEF '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND CODCFO = :CODCFO'
      ''
      '')
    Left = 899
    Top = 455
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'CODCFO'
        ParamType = ptUnknown
      end>
  end
  object cdsFCFOHISTORICO2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFCFOHISTORICO2'
    Left = 536
    Top = 483
  end
  object dspFCFOHISTORICO2: TDataSetProvider
    DataSet = qFCFOHISTORICO2
    OnUpdateError = dspFCFOHISTORICO2UpdateError
    Left = 683
    Top = 483
  end
  object qFCFOHISTORICO2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM FCFOHISTORICO '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND CODCFO = :CODCFO'
      '    AND IDHISTORICO = :IDHISTORICO')
    Left = 827
    Top = 483
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'CODCFO'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'IDHISTORICO'
        ParamType = ptInput
      end>
  end
  object cdsTMOVHISTORICO: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTMOVHISTORICO'
    Left = 60
    Top = 23
  end
  object dspTMOVHISTORICO: TDataSetProvider
    DataSet = qTMOVHISTORICO
    Left = 205
    Top = 23
  end
  object qTMOVHISTORICO: TQuery
    DatabaseName = 'BD'
    Left = 344
    Top = 23
  end
  object cdsTMOVHISTORICO2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTMOVHISTORICO2'
    Left = 536
    Top = 23
  end
  object dspTMOVHISTORICO2: TDataSetProvider
    DataSet = qTMOVHISTORICO2
    OnUpdateError = dspTMOVHISTORICO2UpdateError
    Left = 683
    Top = 23
  end
  object qTMOVHISTORICO2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TMOVHISTORICO '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND IDMOV = :IDMOV')
    Left = 827
    Top = 23
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
  end
  object cdsTTRA: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTTRA'
    Left = 132
    Top = 47
  end
  object dspTTRA: TDataSetProvider
    DataSet = qTTRA
    Left = 277
    Top = 47
  end
  object qTTRA: TQuery
    DatabaseName = 'BD'
    Left = 416
    Top = 47
  end
  object cdsTTRA2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTTRA2'
    Left = 608
    Top = 47
  end
  object dspTTRA2: TDataSetProvider
    DataSet = qTTRA2
    OnUpdateError = dspTTRA2UpdateError
    Left = 755
    Top = 47
  end
  object qTTRA2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TTRA '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND CODTRA = :CODTRA')
    Left = 899
    Top = 47
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODTRA'
        ParamType = ptInput
      end>
  end
  object cdsTNFEESTADUALEVENTHIST: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTNFEESTADUALEVENTHIST'
    Left = 132
    Top = 507
  end
  object dspTNFEESTADUALEVENTHIST: TDataSetProvider
    DataSet = qTNFEESTADUALEVENTHIST
    Left = 277
    Top = 507
  end
  object qTNFEESTADUALEVENTHIST: TQuery
    DatabaseName = 'BD'
    Left = 416
    Top = 507
  end
  object cdsTNFEESTADUALEVENTHIST2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTNFEESTADUALEVENTHIST2'
    Left = 608
    Top = 507
  end
  object dspTNFEESTADUALEVENTHIST2: TDataSetProvider
    DataSet = qTNFEESTADUALEVENTHIST2
    OnUpdateError = dspTNFEESTADUALEVENTHIST2UpdateError
    Left = 755
    Top = 507
  end
  object qTNFEESTADUALEVENTHIST2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TNFEESTADUALEVENTHIST '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '      AND IDEVENTO = :IDEVENTO'
      '      AND IDEVENTHIST = :IDEVENTHIST')
    Left = 899
    Top = 507
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDEVENTO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDEVENTHIST'
        ParamType = ptInput
      end>
  end
  object cdsTPRODUTO: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTPRODUTO'
    Left = 60
    Top = 531
  end
  object dspTPRODUTO: TDataSetProvider
    DataSet = qTPRODUTO
    Left = 205
    Top = 531
  end
  object qTPRODUTO: TQuery
    DatabaseName = 'BD'
    Left = 344
    Top = 531
  end
  object cdsTPRODUTO2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTPRODUTO2'
    Left = 536
    Top = 531
  end
  object dspTPRODUTO2: TDataSetProvider
    DataSet = qTPRODUTO2
    OnUpdateError = dspTPRODUTO2UpdateError
    Left = 683
    Top = 531
  end
  object qTPRODUTO2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TPRODUTO '
      'WHERE CODCOLPRD= :CODCOLPRD'
      '  AND CODIGOPRD = :CODIGOPRD')
    Left = 827
    Top = 531
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLPRD'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODIGOPRD'
        ParamType = ptInput
      end>
  end
  object cdsTPRDCOMPL: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTPRDCOMPL'
    Left = 132
    Top = 547
  end
  object dspTPRDCOMPL: TDataSetProvider
    DataSet = qTPRDCOMPL
    Left = 277
    Top = 547
  end
  object qTPRDCOMPL: TQuery
    DatabaseName = 'BD'
    Left = 416
    Top = 547
  end
  object cdsTPRDCOMPL2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTPRDCOMPL2'
    Left = 608
    Top = 547
  end
  object dspTPRDCOMPL2: TDataSetProvider
    DataSet = qTPRDCOMPL2
    OnUpdateError = dspTPRDCOMPL2UpdateError
    Left = 755
    Top = 547
  end
  object qTPRDCOMPL2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TPRDCOMPL '
      'WHERE CODCOLIGADA= :CODCOLIGADA'
      '   AND IDPRD = :IDPRD')
    Left = 899
    Top = 547
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPRD'
        ParamType = ptInput
      end>
  end
  object cdsDCFOP: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspDCFOP'
    Left = 60
    Top = 576
  end
  object dspDCFOP: TDataSetProvider
    DataSet = qDCFOP
    Left = 205
    Top = 576
  end
  object qDCFOP: TQuery
    DatabaseName = 'BD'
    Left = 344
    Top = 576
  end
  object cdsDCFOP2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspDCFOP2'
    Left = 536
    Top = 576
  end
  object dspDCFOP2: TDataSetProvider
    DataSet = qDCFOP2
    OnUpdateError = dspDCFOP2UpdateError
    Left = 683
    Top = 576
  end
  object qDCFOP2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM DCFOP'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '    AND CODNAT = :CODNAT')
    Left = 827
    Top = 576
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODNAT'
        ParamType = ptInput
      end>
  end
  object qAux2: TQuery
    DatabaseName = 'BD'
    Left = 1049
    Top = 343
  end
  object cdsFLAN: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFLAN'
    Left = 132
    Top = 580
  end
  object dspFLAN: TDataSetProvider
    DataSet = qFLAN
    Left = 277
    Top = 580
  end
  object qFLAN: TQuery
    DatabaseName = 'BD'
    Left = 416
    Top = 580
  end
  object cdsFLAN2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFLAN2'
    Left = 608
    Top = 580
  end
  object dspFLAN2: TDataSetProvider
    DataSet = qFLAN2
    OnUpdateError = dspFLAN2UpdateError
    Left = 755
    Top = 580
  end
  object qFLAN2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM FLAN '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '      AND IDLAN = :IDLAN')
    Left = 899
    Top = 580
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDLAN'
        ParamType = ptInput
      end>
  end
  object cdsFLANCOMPL: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFLANCOMPL'
    Left = 60
    Top = 617
  end
  object dspFLANCOMPL: TDataSetProvider
    DataSet = qFLANCOMPL
    Left = 205
    Top = 617
  end
  object qFLANCOMPL: TQuery
    DatabaseName = 'BD'
    Left = 344
    Top = 617
  end
  object cdsFLANCOMPL2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspFLANCOMPL2'
    Left = 536
    Top = 617
  end
  object dspFLANCOMPL2: TDataSetProvider
    DataSet = qFLANCOMPL2
    OnUpdateError = dspFLANCOMPL2UpdateError
    Left = 683
    Top = 617
  end
  object qFLANCOMPL2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM FLANCOMPL'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '      AND IDLAN = :IDLAN'
      '')
    Left = 827
    Top = 617
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDLAN'
        ParamType = ptInput
      end>
  end
  object cdsTMOVLAN: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTMOVLAN'
    Left = 132
    Top = 633
  end
  object dspTMOVLAN: TDataSetProvider
    DataSet = qTMOVLAN
    Left = 277
    Top = 633
  end
  object qTMOVLAN: TQuery
    DatabaseName = 'BD'
    Left = 416
    Top = 633
  end
  object cdsTMOVLAN2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTMOVLAN2'
    Left = 608
    Top = 633
  end
  object dspTMOVLAN2: TDataSetProvider
    DataSet = qTMOVLAN2
    OnUpdateError = dspTMOVLAN2UpdateError
    Left = 755
    Top = 633
  end
  object qTMOVLAN2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM TMOVLAN '
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '      AND IDLAN = :IDLAN'
      '      AND IDMOV = :IDMOV'
      '')
    Left = 899
    Top = 633
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDLAN'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
  end
  object cdsRetornoDLAF: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspRetornoDLAF'
    Left = 1036
    Top = 442
  end
  object dspRetornoDLAF: TDataSetProvider
    DataSet = qRetornoDLAF
    Left = 1117
    Top = 442
  end
  object qRetornoDLAF: TQuery
    DatabaseName = 'BD'
    Left = 1192
    Top = 442
  end
  object cdsRetornoDLAF2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspRetornoDLAF2'
    Left = 1030
    Top = 520
  end
  object dspRetornoDLAF2: TDataSetProvider
    DataSet = qRetornoDLAF2
    OnUpdateError = dspRetornoDLAF2UpdateError
    Left = 1121
    Top = 520
  end
  object qRetornoDLAF2: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT * FROM DLAF'
      'WHERE CODCOLIGADA = :CODCOLIGADA'
      '      AND IDMOV = :IDMOV'
      '')
    Left = 1201
    Top = 520
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
  end
end
