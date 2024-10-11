object dmGerencial: TdmGerencial
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 218
  Top = 132
  Height = 535
  Width = 940
  object dsVisaoResumo: TDataSource
    DataSet = qVisaoResumo
    Left = 56
    Top = 74
  end
  object qVisaoDetalhe: TQuery
    AfterOpen = qVisaoDetalheAfterOpen
    OnCalcFields = qVisaoDetalheCalcFields
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.CODFILIAL,'
      '       A.CODCOLIGADA,'
      '       A.CODCFO,'
      '       A.NOME,'
      '       A.CODIGOPRD,'
      '       A.IDPRD,'
      '       A.DESCRICAO,'
      '       MAX(A.CODCPG) CODCPG,'
      '       SUM(A.QTDEPESAGEM) QTDEPESAGEM, '
      '       SUM(A.VALORPESAGEM) VALORPESAGEM, '
      '       SUM(A.QTDECOMNOTA) QTDECOMNOTA, '
      '       SUM(A.VALORCOMNOTA) VALORCOMNOTA,'
      '       SUM(A.QTDEPESAGEM_COMPRA) QTDEPESAGEM_COMPRA, '
      '       SUM(A.VALORPESAGEM_COMPRA) VALORPESAGEM_COMPRA,'
      '       SUM(A.QTDEFRETE) QTDEFRETE, '
      '       SUM(A.VALORFRETE) VALORFRETE,'
      '       SUM(A.QTDEPESAGEM) - SUM(A.QTDECOMNOTA) QTDEDIFERENCA,'
      '       SUM(A.VALORPESAGEM) - SUM(A.VALORCOMNOTA) VALORDIFERENCA'
      'FROM ('
      ''
      'SELECT A.CODCOLIGADA,'
      '       A.CODFILIAL,'
      '       E.CODCFO,'
      '       E.NOME, '
      '       D.CODIGOPRD, '
      '       D.IDPRD,'
      '       D.DESCRICAO, '
      
        '       CAST(SUM(C.PESOLIQUIDOTOTAL / 1000) AS NUMERIC (15,2)) QT' +
        'DEPESAGEM ,'
      
        '       CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * isnull(G.VROP2, 0)' +
        ') AS NUMERIC (15,2)) as VALORPESAGEM,'
      '       NULL QTDECOMNOTA,'
      '       NULL VALORCOMNOTA,       '
      '       0.0 QTDEPESAGEM_COMPRA,'
      '       0.0 VALORPESAGEM_COMPRA,'
      '       0.0 QTDEFRETE,'
      '       0.0 VALORFRETE,'
      '       F.CODCPG'
      
        'FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, FC' +
        'FO E, CRMINDEX F , CRMITMINDEX G'
      'WHERE A.CODCOLIGADA = B.CODCOLIGADA '
      '  AND A.IDMOV = B.IDMOV '
      '  AND B.CODCOLIGADA = C.CODCOLIGADA '
      '  AND B.IDPESAGEM = C.IDPESAGEM '
      '  AND B.IDPRD = D.IDPRD '
      '  AND B.CODCOLIGADA = D.CODCOLIGADA '
      '  AND A.CODCFO = E.CODCFO '
      '  AND A.CODCOLCFO = E.CODCOLIGADA '
      '  AND A.CODCFO = F.CODCFO '
      '  AND A.CODCOLIGADA = F.CODCOLIGADA '
      '  AND F.CODCOLIGADA = G.CODCOLIGADA '
      '  AND F.IDINDEX = G.IDINDEX '
      '  AND G.CODCOLIGADA = C.CODCOLIGADA '
      '  AND G.IDPRD = C.IDPRD '
      '  --AND C.DATACRIACAO BETWEEN '#39'08/01/2012'#39' AND '#39'08/31/2012'#39' '
      '  AND C.STATUS <> '#39'2'#39
      'GROUP BY A.CODCOLIGADA,'
      '       A.CODFILIAL,'
      '       E.CODCFO,'
      '       E.NOME, '
      '       D.CODIGOPRD ,'
      '       D.IDPRD, '
      '       D.DESCRICAO,'
      '       F.CODCPG'
      '       '
      'UNION  '
      ''
      'SELECT A.CODCOLIGADA,'
      '       A.CODFILIAL,'
      '       D.CODCFO,'
      '       D.NOME,'
      '       C.CODIGOPRD, '
      '       C.IDPRD,'
      '       C.DESCRICAO, '
      '       NULL QTDEPESAGEM,'
      '       NULL VALORPESAGEM,'
      '       SUM(B.QUANTIDADE) QTDECOMNOTA,'
      '       SUM(B.VALORTOTALITEM) VALORCOMNOTA,'
      '       NULL QTDEPESAGEM_COMPRA,'
      '       NULL VALORPESAGEM_COMPRA,'
      '       0.0 QTDEFRETE,'
      '       0.0 VALORFRETE,'
      '       NULL CODCPG'
      'FROM TMOV A, TITMMOV B, TPRD C,  FCFO D '
      'WHERE A.CODCOLIGADA = B.CODCOLIGADA'
      '  AND A.IDMOV = B.IDMOV '
      '  AND B.CODCOLIGADA = C.CODCOLIGADA '
      '  AND B.IDPRD = C.IDPRD'
      '  AND A.CODCOLCFO = D.CODCOLIGADA'
      '  AND A.CODCFO = D.CODCFO'
      '  AND A.CODFILIAL IN (1,5) '
      '  AND A.CODCOLIGADA = :CODCOLIGADA '
      '  AND A.DATAEMISSAO BETWEEN :DATAINICIAL AND :DATAFINAL'
      
        '  AND A.CODTMV IN ('#39'2.2.12'#39', '#39'2.2.10'#39', '#39'2.2.21'#39','#39'2.2.30'#39','#39'2.2.31' +
        #39')  '
      '  AND A.STATUS <> '#39'C'#39'   '
      '  AND D.CODCFO = :CODCFO'
      
        '  AND A.IDMOV NOT IN (SELECT IDMOVDESTINO FROM TMOVRELAC WHERE T' +
        'IPORELAC = '#39'V'#39')'
      
        'GROUP BY A.CODCOLIGADA, A.CODFILIAL, D.CODCFO, D.NOME, C.CODIGOP' +
        'RD, C.IDPRD,C.DESCRICAO'
      '--ORDER BY D.CODCFO, C.CODIGOPRD'
      '  '
      ') A'
      '--WHERE A.NOME LIKE '#39'%ARTEC%'#39
      'GROUP BY A.CODFILIAL,'
      
        '       A.CODCOLIGADA, A.CODCFO, A.NOME, A.CODIGOPRD,  A.IDPRD, A' +
        '.DESCRICAO'
      'ORDER BY 1, 3 ')
    Left = 177
    Top = 26
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end>
    object qVisaoDetalheCODFILIAL: TSmallintField
      DisplayLabel = 'Filial'
      FieldName = 'CODFILIAL'
    end
    object qVisaoDetalheCODCOLIGADA: TSmallintField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
    end
    object qVisaoDetalheCODCFO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qVisaoDetalheNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qVisaoDetalheCODIGOPRD: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qVisaoDetalheIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object qVisaoDetalheDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      FixedChar = True
      Size = 240
    end
    object qVisaoDetalheQTDEPESAGEM: TFloatField
      Tag = 1
      DisplayLabel = 'Qtde Pesagem'
      FieldName = 'QTDEPESAGEM'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoDetalheVALORPESAGEM: TFloatField
      Tag = 1
      DisplayLabel = 'Valor Pesagem'
      FieldName = 'VALORPESAGEM'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoDetalheQTDECOMNOTA: TFloatField
      Tag = 1
      DisplayLabel = 'Qtde Faturada'
      FieldName = 'QTDECOMNOTA'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoDetalheVALORCOMNOTA: TFloatField
      Tag = 1
      DisplayLabel = 'Valor Faturado'
      FieldName = 'VALORCOMNOTA'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoDetalheQTDEDIFERENCA: TFloatField
      Tag = 1
      DisplayLabel = 'Qtde Diferen'#231'a'
      FieldName = 'QTDEDIFERENCA'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoDetalheVALORDIFERENCA: TFloatField
      Tag = 1
      DisplayLabel = 'Valor Diferen'#231'a'
      FieldName = 'VALORDIFERENCA'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoDetalhePORC_PESAGEM: TFloatField
      DisplayLabel = '% Pesagem'
      FieldKind = fkCalculated
      FieldName = 'PORC_PESAGEM'
      DisplayFormat = '###,###,##0.00'
      Calculated = True
    end
    object qVisaoDetalhePORC_VALOR: TFloatField
      DisplayLabel = '% Valor'
      FieldKind = fkCalculated
      FieldName = 'PORC_VALOR'
      DisplayFormat = '###,###,##0.00'
      Calculated = True
    end
    object qVisaoDetalheQTDEPESAGEM_COMPRA: TFloatField
      Tag = 1
      DisplayLabel = 'Qtde Compra'
      FieldName = 'QTDEPESAGEM_COMPRA'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoDetalheVALORPESAGEM_COMPRA: TFloatField
      Tag = 1
      DisplayLabel = 'Valor Compra'
      FieldName = 'VALORPESAGEM_COMPRA'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoDetalheQTDEFRETE: TFloatField
      Tag = 1
      DisplayLabel = 'Qtde Frete'
      FieldName = 'QTDEFRETE'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoDetalheVALORFRETE: TFloatField
      Tag = 1
      DisplayLabel = 'Valor Frete'
      FieldName = 'VALORFRETE'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoDetalheCODCPG: TStringField
      FieldName = 'CODCPG'
      FixedChar = True
      Size = 10
    end
    object qVisaoDetalheDATAVENCIMENTO: TDateTimeField
      DisplayLabel = 'Data'
      FieldKind = fkCalculated
      FieldName = 'DATAVENCIMENTO'
      EditMask = 'DD/MM/YYYY'
      Calculated = True
    end
    object qVisaoDetalheOBSERVACAOPRODUTO: TStringField
      FieldName = 'OBSERVACAOPRODUTO'
      Size = 100
    end
  end
  object dsVisaoDetalhe: TDataSource
    DataSet = qVisaoDetalhe
    Left = 176
    Top = 74
  end
  object pprGerencial: TppReport
    AutoStop = False
    DataPipeline = ppdbGerencial
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.Orientation = poLandscape
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 210000
    PrinterSetup.mmPaperWidth = 297000
    PrinterSetup.PaperSize = 9
    Units = utMillimeters
    AllowPrintToArchive = True
    AllowPrintToFile = True
    DeviceType = 'Screen'
    EmailSettings.ReportFormat = 'PDF'
    OutlineSettings.CreateNode = False
    OutlineSettings.CreatePageNodes = False
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PDFSettings.EmbedFontOptions = []
    PreviewFormSettings.WindowState = wsMaximized
    PreviewFormSettings.ZoomSetting = zs100Percent
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 322
    Top = 152
    Version = '11.06'
    mmColumnWidth = 0
    DataPipelineName = 'ppdbGerencial'
    object ppHeaderBand1: TppHeaderBand
      BeforeGenerate = ppHeaderBand1BeforeGenerate
      mmBottomOffset = 0
      mmHeight = 34660
      mmPrintPosition = 0
      object ppShape4: TppShape
        UserName = 'Shape4'
        ParentWidth = True
        mmHeight = 16933
        mmLeft = 0
        mmTop = 0
        mmWidth = 284300
        BandType = 0
      end
      object ppLabel1: TppLabel
        UserName = 'Label1'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Relat'#243'rio Gerencial de Fechamento'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 14
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 5842
        mmLeft = 2646
        mmTop = 2117
        mmWidth = 250825
        BandType = 0
      end
      object ppLabel9: TppLabel
        UserName = 'Label9'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Data - '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 258234
        mmTop = 2117
        mmWidth = 8731
        BandType = 0
      end
      object ppSystemVariable1: TppSystemVariable
        UserName = 'SystemVariable1'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 267494
        mmTop = 2117
        mmWidth = 14023
        BandType = 0
      end
      object ppLabel10: TppLabel
        UserName = 'Label10'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Hora - '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 258234
        mmTop = 6879
        mmWidth = 8996
        BandType = 0
      end
      object ppSystemVariable2: TppSystemVariable
        UserName = 'SystemVariable2'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        VarType = vtTime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 267494
        mmTop = 6879
        mmWidth = 11113
        BandType = 0
      end
      object ppLabel14: TppLabel
        UserName = 'Label14'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'P'#225'gina - '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 258234
        mmTop = 11642
        mmWidth = 11906
        BandType = 0
      end
      object ppSystemVariable3: TppSystemVariable
        UserName = 'SystemVariable3'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        VarType = vtPageNo
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 270669
        mmTop = 11642
        mmWidth = 1588
        BandType = 0
      end
      object ppShape2: TppShape
        UserName = 'Shape2'
        Brush.Style = bsClear
        mmHeight = 8202
        mmLeft = 0
        mmTop = 20373
        mmWidth = 47890
        BandType = 0
      end
      object ppLabel19: TppLabel
        UserName = 'Label19'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Per'#237'odo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        TextAlignment = taCentered
        mmHeight = 4233
        mmLeft = 1323
        mmTop = 17992
        mmWidth = 15610
        BandType = 0
      end
      object pplbPeriodo: TppLabel
        UserName = 'Label201'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = '00/00/0000 '#224' 00/00/00000'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = []
        mmHeight = 3704
        mmLeft = 2381
        mmTop = 23019
        mmWidth = 43127
        BandType = 0
      end
      object pplbQuinzena: TppLabel
        UserName = 'lbQuinzena'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = '1'#170' quinzena M'#234's'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4144959
        Font.Name = 'Arial'
        Font.Size = 11
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4657
        mmLeft = 2646
        mmTop = 10319
        mmWidth = 250825
        BandType = 0
      end
      object ppShape5: TppShape
        UserName = 'Shape5'
        Brush.Color = 15326678
        Pen.Color = 4737098
        Shape = stRoundRect
        mmHeight = 5556
        mmLeft = 67733
        mmTop = 24342
        mmWidth = 38100
        BandType = 0
      end
      object ppLabel5: TppLabel
        UserName = 'Label5'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Total'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4868682
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 69056
        mmTop = 25400
        mmWidth = 35454
        BandType = 0
      end
      object ppShape6: TppShape
        UserName = 'Shape6'
        Brush.Color = 14079721
        Pen.Color = 4737098
        Shape = stRoundRect
        mmHeight = 5556
        mmLeft = 108744
        mmTop = 24342
        mmWidth = 38100
        BandType = 0
      end
      object ppLabel8: TppLabel
        UserName = 'Label8'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Notas'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4868682
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 110067
        mmTop = 25400
        mmWidth = 35454
        BandType = 0
      end
      object ppShape7: TppShape
        UserName = 'Shape7'
        Brush.Color = 14281429
        Pen.Color = 4737098
        Shape = stRoundRect
        mmHeight = 5556
        mmLeft = 149754
        mmTop = 24342
        mmWidth = 38100
        BandType = 0
      end
      object ppLabel13: TppLabel
        UserName = 'Label13'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Duplicatas'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4868682
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 151077
        mmTop = 25400
        mmWidth = 35454
        BandType = 0
      end
      object ppShape14: TppShape
        UserName = 'Shape14'
        Brush.Color = 13297652
        Pen.Color = 4737098
        Shape = stRoundRect
        mmHeight = 5556
        mmLeft = 190765
        mmTop = 24342
        mmWidth = 38100
        BandType = 0
      end
      object ppLabel15: TppLabel
        UserName = 'Label15'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Compras'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4868682
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 192088
        mmTop = 25400
        mmWidth = 35454
        BandType = 0
      end
      object ppShape15: TppShape
        UserName = 'Shape15'
        Brush.Color = 14144214
        Pen.Color = 4737098
        Shape = stRoundRect
        mmHeight = 5556
        mmLeft = 231775
        mmTop = 24342
        mmWidth = 23813
        BandType = 0
      end
      object ppLabel40: TppLabel
        UserName = 'Label40'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Frete'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4868682
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 233098
        mmTop = 25400
        mmWidth = 21167
        BandType = 0
      end
      object ppLabel6: TppLabel
        UserName = 'Label6'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Qtde'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 69056
        mmTop = 30692
        mmWidth = 6350
        BandType = 0
      end
      object ppLabel7: TppLabel
        UserName = 'Label7'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Valor'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 97367
        mmTop = 30692
        mmWidth = 7144
        BandType = 0
      end
      object ppLabel11: TppLabel
        UserName = 'Label11'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Qtde'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 110067
        mmTop = 30692
        mmWidth = 6350
        BandType = 0
      end
      object ppLabel12: TppLabel
        UserName = 'Label12'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Valor'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 138377
        mmTop = 30692
        mmWidth = 7144
        BandType = 0
      end
      object ppLabel16: TppLabel
        UserName = 'Label16'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Qtde'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 151077
        mmTop = 30692
        mmWidth = 6350
        BandType = 0
      end
      object ppLabel17: TppLabel
        UserName = 'Label17'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Valor'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 179388
        mmTop = 30692
        mmWidth = 7144
        BandType = 0
      end
      object ppLabel28: TppLabel
        UserName = 'Label28'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Qtde'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 192088
        mmTop = 30692
        mmWidth = 6350
        BandType = 0
      end
      object ppLabel29: TppLabel
        UserName = 'Label29'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Valor'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 220398
        mmTop = 30692
        mmWidth = 7144
        BandType = 0
      end
      object ppLabel41: TppLabel
        UserName = 'Label41'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Valor'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 247121
        mmTop = 30692
        mmWidth = 7144
        BandType = 0
      end
      object ppLine1: TppLine
        UserName = 'Line1'
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Weight = 0.750000000000000000
        mmHeight = 265
        mmLeft = 794
        mmTop = 34131
        mmWidth = 282046
        BandType = 0
      end
      object ppLabel2: TppLabel
        UserName = 'Label2'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'C'#243'digo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 1058
        mmTop = 30692
        mmWidth = 9790
        BandType = 0
      end
      object ppLabel4: TppLabel
        UserName = 'Label4'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Descri'#231#227'o'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 12965
        mmTop = 30692
        mmWidth = 13494
        BandType = 0
      end
      object ppShape26: TppShape
        UserName = 'Shape26'
        Brush.Color = 13628377
        Pen.Color = 4737098
        Shape = stRoundRect
        mmHeight = 5556
        mmLeft = 258498
        mmTop = 24342
        mmWidth = 23283
        BandType = 0
      end
      object ppLabel62: TppLabel
        UserName = 'Label402'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Vencimento'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4868682
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 259821
        mmTop = 25400
        mmWidth = 20638
        BandType = 0
      end
      object ppLabel68: TppLabel
        UserName = 'Label68'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3387
        mmLeft = 274373
        mmTop = 30692
        mmWidth = 6096
        BandType = 0
      end
    end
    object ppDetailBand1: TppDetailBand
      BeforeGenerate = ppDetailBand1BeforeGenerate
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 3175
      mmPrintPosition = 0
      object ppDBText1: TppDBText
        UserName = 'DBText1'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'CODIGOPRD'
        DataPipeline = ppdbGerencial
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 2879
        mmLeft = 1058
        mmTop = 265
        mmWidth = 11377
        BandType = 4
      end
      object ppDBText2: TppDBText
        UserName = 'DBText2'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'DESCRICAOCOMPLETA'
        DataPipeline = ppdbGerencial
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 2879
        mmLeft = 12965
        mmTop = 265
        mmWidth = 52652
        BandType = 4
      end
      object ppDBText4: TppDBText
        UserName = 'DBText4'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'QTDEPESAGEM'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 2879
        mmLeft = 69056
        mmTop = 265
        mmWidth = 14288
        BandType = 4
      end
      object ppDBText5: TppDBText
        UserName = 'DBText5'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'VALORPESAGEM'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 2879
        mmLeft = 83873
        mmTop = 265
        mmWidth = 20638
        BandType = 4
      end
      object ppDBText6: TppDBText
        UserName = 'DBText6'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'QTDECOMNOTA'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 2879
        mmLeft = 110067
        mmTop = 265
        mmWidth = 14288
        BandType = 4
      end
      object ppDBText7: TppDBText
        UserName = 'DBText7'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'VALORCOMNOTA'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 2879
        mmLeft = 124884
        mmTop = 265
        mmWidth = 20638
        BandType = 4
      end
      object ppDBText8: TppDBText
        UserName = 'DBText8'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'QTDEDIFERENCA'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 2879
        mmLeft = 151077
        mmTop = 265
        mmWidth = 14288
        BandType = 4
      end
      object ppDBText9: TppDBText
        UserName = 'DBText9'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'VALORDIFERENCA'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 2879
        mmLeft = 165894
        mmTop = 265
        mmWidth = 20638
        BandType = 4
      end
      object ppDBText10: TppDBText
        UserName = 'DBText10'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'QTDEPESAGEM_COMPRA'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 2879
        mmLeft = 192088
        mmTop = 265
        mmWidth = 14288
        BandType = 4
      end
      object ppDBText19: TppDBText
        UserName = 'DBText19'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'VALORPESAGEM_COMPRA'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 2879
        mmLeft = 206905
        mmTop = 265
        mmWidth = 20638
        BandType = 4
      end
      object ppDBText20: TppDBText
        UserName = 'DBText20'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'VALORFRETE'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 2879
        mmLeft = 233098
        mmTop = 265
        mmWidth = 21167
        BandType = 4
      end
      object pplbVencimentoGerencial: TppLabel
        UserName = 'Label3'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = '00/00/0000'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 2879
        mmLeft = 259821
        mmTop = 265
        mmWidth = 20638
        BandType = 4
      end
    end
    object ppSummaryBand1: TppSummaryBand
      AlignToBottom = False
      mmBottomOffset = 0
      mmHeight = 15875
      mmPrintPosition = 0
      object ppShape8: TppShape
        UserName = 'Shape8'
        Brush.Style = bsClear
        mmHeight = 11906
        mmLeft = 1323
        mmTop = 3440
        mmWidth = 282046
        BandType = 7
      end
      object ppLabel18: TppLabel
        UserName = 'Label18'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Total Geral'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taCentered
        mmHeight = 3810
        mmLeft = 2646
        mmTop = 1323
        mmWidth = 21960
        BandType = 7
      end
      object ppDBCalc7: TppDBCalc
        UserName = 'DBCalc7'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'QTDEPESAGEM'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4144959
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 3387
        mmLeft = 6085
        mmTop = 10583
        mmWidth = 28046
        BandType = 7
      end
      object ppDBCalc8: TppDBCalc
        UserName = 'DBCalc8'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'VALORPESAGEM'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4144959
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 3387
        mmLeft = 34660
        mmTop = 10583
        mmWidth = 29633
        BandType = 7
      end
      object ppDBCalc9: TppDBCalc
        UserName = 'DBCalc9'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'QTDECOMNOTA'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4144959
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 3387
        mmLeft = 67204
        mmTop = 10583
        mmWidth = 28046
        BandType = 7
      end
      object ppDBCalc10: TppDBCalc
        UserName = 'DBCalc10'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'VALORCOMNOTA'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4144959
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 3387
        mmLeft = 95779
        mmTop = 10583
        mmWidth = 29633
        BandType = 7
      end
      object ppDBCalc11: TppDBCalc
        UserName = 'DBCalc11'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'QTDEDIFERENCA'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4144959
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 3387
        mmLeft = 129382
        mmTop = 10583
        mmWidth = 28046
        BandType = 7
      end
      object ppDBCalc12: TppDBCalc
        UserName = 'DBCalc12'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'VALORDIFERENCA'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4144959
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 3387
        mmLeft = 156634
        mmTop = 10583
        mmWidth = 29633
        BandType = 7
      end
      object ppShape9: TppShape
        UserName = 'Shape9'
        Brush.Color = 15326678
        Pen.Color = 4737098
        Shape = stRoundRect
        mmHeight = 4498
        mmLeft = 6085
        mmTop = 5821
        mmWidth = 58208
        BandType = 7
      end
      object ppLabel20: TppLabel
        UserName = 'Label20'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Total'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4868682
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 7408
        mmTop = 6350
        mmWidth = 55563
        BandType = 7
      end
      object ppShape10: TppShape
        UserName = 'Shape10'
        Brush.Color = 14079721
        Pen.Color = 4737098
        Shape = stRoundRect
        mmHeight = 4498
        mmLeft = 67204
        mmTop = 5821
        mmWidth = 58208
        BandType = 7
      end
      object ppLabel22: TppLabel
        UserName = 'Label22'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Notas'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4868682
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 68527
        mmTop = 6350
        mmWidth = 55563
        BandType = 7
      end
      object ppShape11: TppShape
        UserName = 'Shape11'
        Brush.Color = 14281429
        Pen.Color = 4737098
        Shape = stRoundRect
        mmHeight = 4498
        mmLeft = 128059
        mmTop = 5821
        mmWidth = 58208
        BandType = 7
      end
      object ppLabel23: TppLabel
        UserName = 'Label23'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Duplicatas'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4868682
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 129382
        mmTop = 6350
        mmWidth = 55563
        BandType = 7
      end
      object ppDBCalc16: TppDBCalc
        UserName = 'DBCalc16'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'QTDEPESAGEM_COMPRA'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4144959
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 3387
        mmLeft = 189442
        mmTop = 10583
        mmWidth = 28046
        BandType = 7
      end
      object ppDBCalc17: TppDBCalc
        UserName = 'DBCalc101'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'VALORPESAGEM_COMPRA'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4144959
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 3387
        mmLeft = 218017
        mmTop = 10583
        mmWidth = 29633
        BandType = 7
      end
      object ppShape17: TppShape
        UserName = 'Shape101'
        Brush.Color = 13297652
        Pen.Color = 4737098
        Shape = stRoundRect
        mmHeight = 4498
        mmLeft = 189442
        mmTop = 5821
        mmWidth = 58208
        BandType = 7
      end
      object ppLabel42: TppLabel
        UserName = 'Label42'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Compras'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4868682
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 190765
        mmTop = 6350
        mmWidth = 55563
        BandType = 7
      end
      object ppDBCalc19: TppDBCalc
        UserName = 'DBCalc19'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'VALORFRETE'
        DataPipeline = ppdbGerencial
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4144959
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppdbGerencial'
        mmHeight = 3387
        mmLeft = 251884
        mmTop = 10583
        mmWidth = 25665
        BandType = 7
      end
      object ppShape16: TppShape
        UserName = 'Shape16'
        Brush.Color = 14144214
        Pen.Color = 4737098
        Shape = stRoundRect
        mmHeight = 4498
        mmLeft = 250561
        mmTop = 5821
        mmWidth = 28310
        BandType = 7
      end
      object ppLabel43: TppLabel
        UserName = 'Label43'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Frete'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4868682
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 251884
        mmTop = 6350
        mmWidth = 25665
        BandType = 7
      end
    end
    object ppGroup1: TppGroup
      BreakName = 'CODCFO'
      DataPipeline = ppdbGerencial
      KeepTogether = True
      OutlineSettings.CreateNode = True
      NewFile = False
      StartOnOddPage = False
      UserName = 'Group1'
      mmNewColumnThreshold = 0
      mmNewPageThreshold = 0
      DataPipelineName = 'ppdbGerencial'
      object ppGroupHeaderBand1: TppGroupHeaderBand
        mmBottomOffset = 0
        mmHeight = 5027
        mmPrintPosition = 0
        object ppShape1: TppShape
          UserName = 'Shape1'
          Brush.Color = 3355443
          mmHeight = 4498
          mmLeft = 0
          mmTop = 265
          mmWidth = 284428
          BandType = 3
          GroupNo = 0
        end
        object ppDBText3: TppDBText
          UserName = 'DBText3'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'NOME'
          DataPipeline = ppdbGerencial
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          DataPipelineName = 'ppdbGerencial'
          mmHeight = 3440
          mmLeft = 1058
          mmTop = 794
          mmWidth = 281782
          BandType = 3
          GroupNo = 0
        end
      end
      object ppGroupFooterBand1: TppGroupFooterBand
        HideWhenOneDetail = False
        mmBottomOffset = 0
        mmHeight = 6085
        mmPrintPosition = 0
        object ppShape3: TppShape
          UserName = 'Shape3'
          Brush.Style = bsClear
          mmHeight = 265
          mmLeft = 49213
          mmTop = 1323
          mmWidth = 233628
          BandType = 5
          GroupNo = 0
        end
        object ppLabel21: TppLabel
          UserName = 'Label21'
          HyperlinkColor = clBlue
          AutoSize = False
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          Caption = 'SubTotal'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          TextAlignment = taCentered
          mmHeight = 3387
          mmLeft = 49477
          mmTop = 1852
          mmWidth = 17727
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc1: TppDBCalc
          UserName = 'DBCalc1'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'QTDEPESAGEM'
          DataPipeline = ppdbGerencial
          DisplayFormat = '###,###,##0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4144959
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup1
          Transparent = True
          DataPipelineName = 'ppdbGerencial'
          mmHeight = 3387
          mmLeft = 69056
          mmTop = 1852
          mmWidth = 14288
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc2: TppDBCalc
          UserName = 'DBCalc2'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'VALORPESAGEM'
          DataPipeline = ppdbGerencial
          DisplayFormat = '###,###,##0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4144959
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup1
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppdbGerencial'
          mmHeight = 3387
          mmLeft = 83873
          mmTop = 1852
          mmWidth = 20638
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc3: TppDBCalc
          UserName = 'DBCalc3'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'QTDECOMNOTA'
          DataPipeline = ppdbGerencial
          DisplayFormat = '###,###,##0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4144959
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup1
          Transparent = True
          DataPipelineName = 'ppdbGerencial'
          mmHeight = 3387
          mmLeft = 110067
          mmTop = 1852
          mmWidth = 14288
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc4: TppDBCalc
          UserName = 'DBCalc4'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'VALORCOMNOTA'
          DataPipeline = ppdbGerencial
          DisplayFormat = '###,###,##0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4144959
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup1
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppdbGerencial'
          mmHeight = 3387
          mmLeft = 124884
          mmTop = 1852
          mmWidth = 20638
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc5: TppDBCalc
          UserName = 'DBCalc5'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'QTDEDIFERENCA'
          DataPipeline = ppdbGerencial
          DisplayFormat = '###,###,##0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4144959
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup1
          Transparent = True
          DataPipelineName = 'ppdbGerencial'
          mmHeight = 3387
          mmLeft = 151077
          mmTop = 1852
          mmWidth = 14288
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc6: TppDBCalc
          UserName = 'DBCalc6'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'VALORDIFERENCA'
          DataPipeline = ppdbGerencial
          DisplayFormat = '###,###,##0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4144959
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup1
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppdbGerencial'
          mmHeight = 3387
          mmLeft = 165894
          mmTop = 1852
          mmWidth = 20638
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc13: TppDBCalc
          UserName = 'DBCalc13'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'QTDEPESAGEM_COMPRA'
          DataPipeline = ppdbGerencial
          DisplayFormat = '###,###,##0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4144959
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup1
          Transparent = True
          DataPipelineName = 'ppdbGerencial'
          mmHeight = 3387
          mmLeft = 192088
          mmTop = 1852
          mmWidth = 14288
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc14: TppDBCalc
          UserName = 'DBCalc14'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'VALORPESAGEM_COMPRA'
          DataPipeline = ppdbGerencial
          DisplayFormat = '###,###,##0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4144959
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup1
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppdbGerencial'
          mmHeight = 3387
          mmLeft = 206905
          mmTop = 1852
          mmWidth = 20638
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc15: TppDBCalc
          UserName = 'DBCalc15'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'VALORFRETE'
          DataPipeline = ppdbGerencial
          DisplayFormat = '###,###,##0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4144959
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup1
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppdbGerencial'
          mmHeight = 3387
          mmLeft = 233098
          mmTop = 1852
          mmWidth = 21167
          BandType = 5
          GroupNo = 0
        end
      end
    end
    object ppParameterList1: TppParameterList
    end
  end
  object dsGerencial: TDataSource
    DataSet = qGerencial
    Left = 56
    Top = 152
  end
  object qGerencial: TQuery
    OnCalcFields = qGerencialCalcFields
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.CODCFO,'
      '       A.NOME,'
      '       A.CODIGOPRD,'
      '       A.DESCRICAO,'
      '       MAX(A.CODCPG) CODCPG, '
      '       SUM(A.QTDEPESAGEM) QTDEPESAGEM, '
      '       SUM(A.VALORPESAGEM) VALORPESAGEM, '
      '       SUM(A.QTDECOMNOTA) QTDECOMNOTA, '
      '       SUM(A.VALORCOMNOTA) VALORCOMNOTA,'
      '       SUM(A.QTDEPESAGEM_COMPRA) QTDEPESAGEM_COMPRA, '
      '       SUM(A.VALORPESAGEM_COMPRA) VALORPESAGEM_COMPRA,'
      '       SUM(A.QTDEFRETE) QTDEFRETE, '
      '       SUM(A.VALORFRETE) VALORFRETE,'
      '       SUM(A.QTDEPESAGEM) - SUM(A.QTDECOMNOTA) QTDEDIFERENCA,'
      '       SUM(A.VALORPESAGEM) - SUM(A.VALORCOMNOTA) VALORDIFERENCA'
      'FROM ('
      ''
      'SELECT A.CODCOLIGADA,'
      '       E.CODCFO,'
      '       E.NOME, '
      '       D.CODIGOPRD, '
      '       D.DESCRICAO, '
      
        '       CAST(SUM(C.PESOLIQUIDOTOTAL / 1000) AS NUMERIC (15,2)) QT' +
        'DEPESAGEM ,'
      
        '       CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * isnull(G.VROP2, 0)' +
        ') AS NUMERIC (15,2)) as VALORPESAGEM,'
      '       NULL QTDECOMNOTA,'
      '       NULL VALORCOMNOTA,       '
      '       0.0 QTDEPESAGEM_COMPRA,'
      '       0.0 VALORPESAGEM_COMPRA,'
      '       0.0 QTDEFRETE,'
      '       0.0 VALORFRETE,'
      '       F.CODCPG'
      
        'FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, FC' +
        'FO E, CRMINDEX F , CRMITMINDEX G'
      'WHERE A.CODCOLIGADA = B.CODCOLIGADA '
      '  AND A.IDMOV = B.IDMOV '
      '  AND B.CODCOLIGADA = C.CODCOLIGADA '
      '  AND B.IDPESAGEM = C.IDPESAGEM '
      '  AND B.IDPRD = D.IDPRD '
      '  AND B.CODCOLIGADA = D.CODCOLIGADA '
      '  AND A.CODCFO = E.CODCFO '
      '  AND A.CODCOLCFO = E.CODCOLIGADA '
      '  AND A.CODCFO = F.CODCFO '
      '  AND A.CODCOLIGADA = F.CODCOLIGADA '
      '  AND F.CODCOLIGADA = G.CODCOLIGADA '
      '  AND F.IDINDEX = G.IDINDEX '
      '  AND G.CODCOLIGADA = C.CODCOLIGADA '
      '  AND G.IDPRD = C.IDPRD '
      '  --AND C.DATACRIACAO BETWEEN '#39'08/01/2012'#39' AND '#39'08/31/2012'#39' '
      '  AND C.STATUS <> '#39'2'#39
      'GROUP BY A.CODCOLIGADA,'
      '       E.CODCFO,'
      '       E.NOME, '
      '       D.CODIGOPRD , '
      '       D.DESCRICAO,'
      '       F.CODCPG'
      '       '
      'UNION  '
      ''
      'SELECT A.CODCOLIGADA,'
      '       D.CODCFO,'
      '       D.NOME,'
      '       C.CODIGOPRD, '
      '       C.DESCRICAO, '
      '       NULL QTDEPESAGEM,'
      '       NULL VALORPESAGEM,'
      '       SUM(B.QUANTIDADE) QTDECOMNOTA,'
      '       SUM(B.VALORTOTALITEM) VALORCOMNOTA,'
      '       0 QTDEPESAGEM_COMPRA,'
      '       0 VALORPESAGEM_COMPRA,'
      '       0.0 QTDEFRETE,'
      '       0.0 VALORFRETE,'
      '       NULL CODCPG'
      'FROM TMOV A, TITMMOV B, TPRD C,  FCFO D '
      'WHERE A.CODCOLIGADA = B.CODCOLIGADA'
      '  AND A.IDMOV = B.IDMOV '
      '  AND B.CODCOLIGADA = C.CODCOLIGADA '
      '  AND B.IDPRD = C.IDPRD'
      '  AND A.CODCOLCFO = D.CODCOLIGADA'
      '  AND A.CODCFO = D.CODCFO'
      '  AND A.CODFILIAL IN (1,5) '
      '  AND A.CODCOLIGADA = :CODCOLIGADA '
      '  AND A.DATAEMISSAO BETWEEN :DATAINICIAL AND :DATAFINAL'
      
        '  AND A.CODTMV IN ('#39'2.2.12'#39', '#39'2.2.10'#39', '#39'2.2.21'#39','#39'2.2.30'#39','#39'2.2.31' +
        #39')  '
      '  AND A.STATUS <> '#39'C'#39'   '
      
        '  AND A.IDMOV NOT IN (SELECT IDMOVDESTINO FROM TMOVRELAC WHERE T' +
        'IPORELAC = '#39'V'#39')'
      
        'GROUP BY A.CODCOLIGADA, D.CODCFO, D.NOME, C.CODIGOPRD, C.DESCRIC' +
        'AO'
      '--ORDER BY D.CODCFO, C.CODIGOPRD'
      '  '
      ') A'
      '--WHERE A.NOME LIKE '#39'%ARTEC%'#39
      'GROUP BY A.CODCFO, A.NOME, A.CODIGOPRD, A.DESCRICAO'
      'ORDER BY 1, 3 ')
    Left = 139
    Top = 152
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end>
    object qGerencialCODCFO: TStringField
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qGerencialNOME: TStringField
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qGerencialCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qGerencialDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      FixedChar = True
      Size = 240
    end
    object qGerencialQTDEPESAGEM: TFloatField
      FieldName = 'QTDEPESAGEM'
    end
    object qGerencialVALORPESAGEM: TFloatField
      FieldName = 'VALORPESAGEM'
    end
    object qGerencialQTDECOMNOTA: TFloatField
      FieldName = 'QTDECOMNOTA'
    end
    object qGerencialVALORCOMNOTA: TFloatField
      FieldName = 'VALORCOMNOTA'
    end
    object qGerencialQTDEDIFERENCA: TFloatField
      FieldName = 'QTDEDIFERENCA'
    end
    object qGerencialVALORDIFERENCA: TFloatField
      FieldName = 'VALORDIFERENCA'
    end
    object qGerencialQTDEPESAGEM_COMPRA: TFloatField
      FieldName = 'QTDEPESAGEM_COMPRA'
    end
    object qGerencialVALORPESAGEM_COMPRA: TFloatField
      FieldName = 'VALORPESAGEM_COMPRA'
    end
    object qGerencialQTDEFRETE: TFloatField
      FieldName = 'QTDEFRETE'
    end
    object qGerencialVALORFRETE: TFloatField
      FieldName = 'VALORFRETE'
    end
    object qGerencialCODCPG: TStringField
      FieldName = 'CODCPG'
      FixedChar = True
      Size = 10
    end
    object qGerencialDESCRICAOCOMPLETA: TStringField
      FieldKind = fkCalculated
      FieldName = 'DESCRICAOCOMPLETA'
      Size = 100
      Calculated = True
    end
    object qGerencialOBSERVACAOPRODUTO: TStringField
      FieldName = 'OBSERVACAOPRODUTO'
      Size = 100
    end
  end
  object ppdbGerencial: TppDBPipeline
    DataSource = dsGerencial
    UserName = 'dbGerencial'
    Left = 232
    Top = 152
    object ppdbGerencialppField1: TppField
      FieldAlias = 'CODCFO'
      FieldName = 'CODCFO'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 0
      Searchable = False
      Sortable = False
    end
    object ppdbGerencialppField2: TppField
      FieldAlias = 'NOME'
      FieldName = 'NOME'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 1
      Searchable = False
      Sortable = False
    end
    object ppdbGerencialppField3: TppField
      FieldAlias = 'CODIGOPRD'
      FieldName = 'CODIGOPRD'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 2
      Searchable = False
      Sortable = False
    end
    object ppdbGerencialppField4: TppField
      FieldAlias = 'DESCRICAO'
      FieldName = 'DESCRICAO'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 3
      Searchable = False
      Sortable = False
    end
    object ppdbGerencialppField5: TppField
      FieldAlias = 'QTDEPESAGEM'
      FieldName = 'QTDEPESAGEM'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 4
      Searchable = False
      Sortable = False
    end
    object ppdbGerencialppField6: TppField
      FieldAlias = 'VALORPESAGEM'
      FieldName = 'VALORPESAGEM'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 5
      Searchable = False
      Sortable = False
    end
    object ppdbGerencialppField7: TppField
      FieldAlias = 'QTDECOMNOTA'
      FieldName = 'QTDECOMNOTA'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 6
      Searchable = False
      Sortable = False
    end
    object ppdbGerencialppField8: TppField
      FieldAlias = 'VALORCOMNOTA'
      FieldName = 'VALORCOMNOTA'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 7
      Searchable = False
      Sortable = False
    end
    object ppdbGerencialppField9: TppField
      FieldAlias = 'QTDEDIFERENCA'
      FieldName = 'QTDEDIFERENCA'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 8
      Searchable = False
      Sortable = False
    end
    object ppdbGerencialppField10: TppField
      FieldAlias = 'VALORDIFERENCA'
      FieldName = 'VALORDIFERENCA'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 9
      Searchable = False
      Sortable = False
    end
    object ppdbGerencialppField11: TppField
      FieldAlias = 'QTDEPESAGEM_COMPRA'
      FieldName = 'QTDEPESAGEM_COMPRA'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 10
      Searchable = False
      Sortable = False
    end
    object ppdbGerencialppField12: TppField
      FieldAlias = 'VALORPESAGEM_COMPRA'
      FieldName = 'VALORPESAGEM_COMPRA'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 11
      Searchable = False
      Sortable = False
    end
    object ppdbGerencialppField13: TppField
      FieldAlias = 'QTDEFRETE'
      FieldName = 'QTDEFRETE'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 12
      Searchable = False
      Sortable = False
    end
    object ppdbGerencialppField14: TppField
      FieldAlias = 'VALORFRETE'
      FieldName = 'VALORFRETE'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 13
      Searchable = False
      Sortable = False
    end
    object ppdbGerencialppField15: TppField
      FieldAlias = 'CODCPG'
      FieldName = 'CODCPG'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 14
      Searchable = False
      Sortable = False
    end
    object ppdbGerencialppField16: TppField
      FieldAlias = 'DESCRICAOCOMPLETA'
      FieldName = 'DESCRICAOCOMPLETA'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 15
      Searchable = False
      Sortable = False
    end
    object ppdbGerencialppField17: TppField
      FieldAlias = 'OBSERVACAOPRODUTO'
      FieldName = 'OBSERVACAOPRODUTO'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 16
      Searchable = False
      Sortable = False
    end
  end
  object dsLiberacao: TDataSource
    DataSet = qLiberacao
    Left = 288
    Top = 74
  end
  object qFCFO: TQuery
    DatabaseName = 'BD2'
    SQL.Strings = (
      
        'SELECT * FROM FCFO WHERE CODCOLIGADA = :CODCOLIGADA OR CODCOLIGA' +
        'DA = 0')
    Left = 497
    Top = 26
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qFCFOCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.FCFO.CODCOLIGADA'
    end
    object qFCFOCODCFO: TStringField
      FieldName = 'CODCFO'
      Origin = 'BD.FCFO.CODCFO'
      FixedChar = True
      Size = 25
    end
    object qFCFONOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Origin = 'BD.FCFO.NOMEFANTASIA'
      FixedChar = True
      Size = 60
    end
    object qFCFONOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD.FCFO.NOME'
      FixedChar = True
      Size = 60
    end
    object qFCFOCGCCFO: TStringField
      FieldName = 'CGCCFO'
      Origin = 'BD.FCFO.CGCCFO'
      FixedChar = True
    end
    object qFCFOINSCRESTADUAL: TStringField
      FieldName = 'INSCRESTADUAL'
      Origin = 'BD.FCFO.INSCRESTADUAL'
      FixedChar = True
    end
    object qFCFOPAGREC: TSmallintField
      FieldName = 'PAGREC'
      Origin = 'BD.FCFO.PAGREC'
    end
    object qFCFORUA: TStringField
      FieldName = 'RUA'
      Origin = 'BD.FCFO.RUA'
      FixedChar = True
      Size = 100
    end
    object qFCFONUMERO: TStringField
      FieldName = 'NUMERO'
      Origin = 'BD.FCFO.NUMERO'
      FixedChar = True
      Size = 8
    end
    object qFCFOCOMPLEMENTO: TStringField
      FieldName = 'COMPLEMENTO'
      Origin = 'BD.FCFO.COMPLEMENTO'
      FixedChar = True
      Size = 60
    end
    object qFCFOBAIRRO: TStringField
      FieldName = 'BAIRRO'
      Origin = 'BD.FCFO.BAIRRO'
      FixedChar = True
      Size = 80
    end
    object qFCFOCIDADE: TStringField
      FieldName = 'CIDADE'
      Origin = 'BD.FCFO.CIDADE'
      FixedChar = True
      Size = 32
    end
    object qFCFOCODETD: TStringField
      FieldName = 'CODETD'
      Origin = 'BD.FCFO.CODETD'
      FixedChar = True
      Size = 2
    end
    object qFCFOCEP: TStringField
      FieldName = 'CEP'
      Origin = 'BD.FCFO.CEP'
      FixedChar = True
      Size = 9
    end
    object qFCFOTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Origin = 'BD.FCFO.TELEFONE'
      FixedChar = True
      Size = 15
    end
    object qFCFORUAPGTO: TStringField
      FieldName = 'RUAPGTO'
      Origin = 'BD.FCFO.RUAPGTO'
      FixedChar = True
      Size = 100
    end
    object qFCFONUMEROPGTO: TStringField
      FieldName = 'NUMEROPGTO'
      Origin = 'BD.FCFO.NUMEROPGTO'
      FixedChar = True
      Size = 8
    end
    object qFCFOCOMPLEMENTOPGTO: TStringField
      FieldName = 'COMPLEMENTOPGTO'
      Origin = 'BD.FCFO.COMPLEMENTOPGTO'
      FixedChar = True
      Size = 60
    end
    object qFCFOBAIRROPGTO: TStringField
      FieldName = 'BAIRROPGTO'
      Origin = 'BD.FCFO.BAIRROPGTO'
      FixedChar = True
      Size = 80
    end
    object qFCFOCIDADEPGTO: TStringField
      FieldName = 'CIDADEPGTO'
      Origin = 'BD.FCFO.CIDADEPGTO'
      FixedChar = True
      Size = 32
    end
    object qFCFOCODETDPGTO: TStringField
      FieldName = 'CODETDPGTO'
      Origin = 'BD.FCFO.CODETDPGTO'
      FixedChar = True
      Size = 2
    end
    object qFCFOCEPPGTO: TStringField
      FieldName = 'CEPPGTO'
      Origin = 'BD.FCFO.CEPPGTO'
      FixedChar = True
      Size = 9
    end
    object qFCFOTELEFONEPGTO: TStringField
      FieldName = 'TELEFONEPGTO'
      Origin = 'BD.FCFO.TELEFONEPGTO'
      FixedChar = True
      Size = 15
    end
    object qFCFORUAENTREGA: TStringField
      FieldName = 'RUAENTREGA'
      Origin = 'BD.FCFO.RUAENTREGA'
      FixedChar = True
      Size = 100
    end
    object qFCFONUMEROENTREGA: TStringField
      FieldName = 'NUMEROENTREGA'
      Origin = 'BD.FCFO.NUMEROENTREGA'
      FixedChar = True
      Size = 8
    end
    object qFCFOCOMPLEMENTREGA: TStringField
      FieldName = 'COMPLEMENTREGA'
      Origin = 'BD.FCFO.COMPLEMENTREGA'
      FixedChar = True
      Size = 60
    end
    object qFCFOBAIRROENTREGA: TStringField
      FieldName = 'BAIRROENTREGA'
      Origin = 'BD.FCFO.BAIRROENTREGA'
      FixedChar = True
      Size = 80
    end
    object qFCFOCIDADEENTREGA: TStringField
      FieldName = 'CIDADEENTREGA'
      Origin = 'BD.FCFO.CIDADEENTREGA'
      FixedChar = True
      Size = 32
    end
    object qFCFOCODETDENTREGA: TStringField
      FieldName = 'CODETDENTREGA'
      Origin = 'BD.FCFO.CODETDENTREGA'
      FixedChar = True
      Size = 2
    end
    object qFCFOCEPENTREGA: TStringField
      FieldName = 'CEPENTREGA'
      Origin = 'BD.FCFO.CEPENTREGA'
      FixedChar = True
      Size = 9
    end
    object qFCFOTELEFONEENTREGA: TStringField
      FieldName = 'TELEFONEENTREGA'
      Origin = 'BD.FCFO.TELEFONEENTREGA'
      FixedChar = True
      Size = 15
    end
    object qFCFOFAX: TStringField
      FieldName = 'FAX'
      Origin = 'BD.FCFO.FAX'
      FixedChar = True
      Size = 15
    end
    object qFCFOTELEX: TStringField
      FieldName = 'TELEX'
      Origin = 'BD.FCFO.TELEX'
      FixedChar = True
      Size = 15
    end
    object qFCFOEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'BD.FCFO.EMAIL'
      FixedChar = True
      Size = 60
    end
    object qFCFOCONTATO: TStringField
      FieldName = 'CONTATO'
      Origin = 'BD.FCFO.CONTATO'
      FixedChar = True
      Size = 40
    end
    object qFCFOCODTCF: TStringField
      FieldName = 'CODTCF'
      Origin = 'BD.FCFO.CODTCF'
      FixedChar = True
      Size = 25
    end
    object qFCFOATIVO: TSmallintField
      FieldName = 'ATIVO'
      Origin = 'BD.FCFO.ATIVO'
    end
    object qFCFOLIMITECREDITO: TFloatField
      FieldName = 'LIMITECREDITO'
      Origin = 'BD.FCFO.LIMITECREDITO'
    end
    object qFCFOVALORULTIMOLAN: TFloatField
      FieldName = 'VALORULTIMOLAN'
      Origin = 'BD.FCFO.VALORULTIMOLAN'
    end
    object qFCFOTIPOINSCRCNAB: TSmallintField
      FieldName = 'TIPOINSCRCNAB'
      Origin = 'BD.FCFO.TIPOINSCRCNAB'
    end
    object qFCFOSIMBMOEDAINDEX: TStringField
      FieldName = 'SIMBMOEDAINDEX'
      Origin = 'BD.FCFO.SIMBMOEDAINDEX'
      FixedChar = True
      Size = 10
    end
    object qFCFODATAULTALTERACAO: TDateTimeField
      FieldName = 'DATAULTALTERACAO'
      Origin = 'BD.FCFO.DATAULTALTERACAO'
    end
    object qFCFODATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.FCFO.DATACRIACAO'
    end
    object qFCFODATAULTMOVIMENTO: TDateTimeField
      FieldName = 'DATAULTMOVIMENTO'
      Origin = 'BD.FCFO.DATAULTMOVIMENTO'
    end
    object qFCFOCONTEVENTOCONTAB: TSmallintField
      FieldName = 'CONTEVENTOCONTAB'
      Origin = 'BD.FCFO.CONTEVENTOCONTAB'
    end
    object qFCFOCAMPOLIVRE: TStringField
      FieldName = 'CAMPOLIVRE'
      Origin = 'BD.FCFO.CAMPOLIVRE'
      FixedChar = True
      Size = 40
    end
    object qFCFOCAMPOALFAOP1: TStringField
      FieldName = 'CAMPOALFAOP1'
      Origin = 'BD.FCFO.CAMPOALFAOP1'
      FixedChar = True
      Size = 40
    end
    object qFCFOCAMPOALFAOP2: TStringField
      FieldName = 'CAMPOALFAOP2'
      Origin = 'BD.FCFO.CAMPOALFAOP2'
      FixedChar = True
      Size = 40
    end
    object qFCFOCAMPOALFAOP3: TStringField
      FieldName = 'CAMPOALFAOP3'
      Origin = 'BD.FCFO.CAMPOALFAOP3'
      FixedChar = True
      Size = 40
    end
    object qFCFOVALOROP1: TFloatField
      FieldName = 'VALOROP1'
      Origin = 'BD.FCFO.VALOROP1'
    end
    object qFCFOVALOROP2: TFloatField
      FieldName = 'VALOROP2'
      Origin = 'BD.FCFO.VALOROP2'
    end
    object qFCFOVALOROP3: TFloatField
      FieldName = 'VALOROP3'
      Origin = 'BD.FCFO.VALOROP3'
    end
    object qFCFODATAOP1: TDateTimeField
      FieldName = 'DATAOP1'
      Origin = 'BD.FCFO.DATAOP1'
    end
    object qFCFODATAOP2: TDateTimeField
      FieldName = 'DATAOP2'
      Origin = 'BD.FCFO.DATAOP2'
    end
    object qFCFODATAOP3: TDateTimeField
      FieldName = 'DATAOP3'
      Origin = 'BD.FCFO.DATAOP3'
    end
    object qFCFOCODTRA: TStringField
      FieldName = 'CODTRA'
      Origin = 'BD.FCFO.CODTRA'
      FixedChar = True
      Size = 5
    end
    object qFCFOCHAPA: TStringField
      FieldName = 'CHAPA'
      Origin = 'BD.FCFO.CHAPA'
      FixedChar = True
      Size = 16
    end
    object qFCFOSTATUSCOTACAO: TStringField
      FieldName = 'STATUSCOTACAO'
      Origin = 'BD.FCFO.STATUSCOTACAO'
      FixedChar = True
      Size = 1
    end
    object qFCFODTINICATIVIDADES: TDateTimeField
      FieldName = 'DTINICATIVIDADES'
      Origin = 'BD.FCFO.DTINICATIVIDADES'
    end
    object qFCFOPATRIMONIO: TFloatField
      FieldName = 'PATRIMONIO'
      Origin = 'BD.FCFO.PATRIMONIO'
    end
    object qFCFONUMFUNCIONARIOS: TIntegerField
      FieldName = 'NUMFUNCIONARIOS'
      Origin = 'BD.FCFO.NUMFUNCIONARIOS'
    end
    object qFCFOCODCOLCHAVESESTRANG: TSmallintField
      FieldName = 'CODCOLCHAVESESTRANG'
      Origin = 'BD.FCFO.CODCOLCHAVESESTRANG'
    end
    object qFCFOCODCOLTCF: TSmallintField
      FieldName = 'CODCOLTCF'
      Origin = 'BD.FCFO.CODCOLTCF'
    end
    object qFCFOFAXDEDICADO: TSmallintField
      FieldName = 'FAXDEDICADO'
      Origin = 'BD.FCFO.FAXDEDICADO'
    end
    object qFCFOCODMUNICIPIO: TStringField
      FieldName = 'CODMUNICIPIO'
      Origin = 'BD.FCFO.CODMUNICIPIO'
      FixedChar = True
    end
    object qFCFOCODCOLCONTAGER: TSmallintField
      FieldName = 'CODCOLCONTAGER'
      Origin = 'BD.FCFO.CODCOLCONTAGER'
    end
    object qFCFOCODCONTAGER: TStringField
      FieldName = 'CODCONTAGER'
      Origin = 'BD.FCFO.CODCONTAGER'
      FixedChar = True
      Size = 40
    end
    object qFCFOFORMAPAGAMENTO: TSmallintField
      FieldName = 'FORMAPAGAMENTO'
      Origin = 'BD.FCFO.FORMAPAGAMENTO'
    end
    object qFCFOIDENTPORCNPJ: TSmallintField
      FieldName = 'IDENTPORCNPJ'
      Origin = 'BD.FCFO.IDENTPORCNPJ'
    end
    object qFCFOINSCRMUNICIPAL: TStringField
      FieldName = 'INSCRMUNICIPAL'
      Origin = 'BD.FCFO.INSCRMUNICIPAL'
      FixedChar = True
    end
    object qFCFOPESSOAFISOUJUR: TStringField
      FieldName = 'PESSOAFISOUJUR'
      Origin = 'BD.FCFO.PESSOAFISOUJUR'
      FixedChar = True
      Size = 1
    end
    object qFCFOCONTATOPGTO: TStringField
      FieldName = 'CONTATOPGTO'
      Origin = 'BD.FCFO.CONTATOPGTO'
      FixedChar = True
      Size = 40
    end
    object qFCFOCONTATOENTREGA: TStringField
      FieldName = 'CONTATOENTREGA'
      Origin = 'BD.FCFO.CONTATOENTREGA'
      FixedChar = True
      Size = 40
    end
    object qFCFOPAIS: TStringField
      FieldName = 'PAIS'
      Origin = 'BD.FCFO.PAIS'
      FixedChar = True
    end
    object qFCFOPAISPAGTO: TStringField
      FieldName = 'PAISPAGTO'
      Origin = 'BD.FCFO.PAISPAGTO'
      FixedChar = True
    end
    object qFCFOPAISENTREGA: TStringField
      FieldName = 'PAISENTREGA'
      Origin = 'BD.FCFO.PAISENTREGA'
      FixedChar = True
    end
    object qFCFOULTIMODOCUMENTO: TStringField
      FieldName = 'ULTIMODOCUMENTO'
      Origin = 'BD.FCFO.ULTIMODOCUMENTO'
      FixedChar = True
      Size = 40
    end
    object qFCFOCONTRIBUINTE: TSmallintField
      FieldName = 'CONTRIBUINTE'
      Origin = 'BD.FCFO.CONTRIBUINTE'
    end
    object qFCFOCFOIMOB: TSmallintField
      FieldName = 'CFOIMOB'
      Origin = 'BD.FCFO.CFOIMOB'
    end
    object qFCFOTIPODOC: TStringField
      FieldName = 'TIPODOC'
      Origin = 'BD.FCFO.TIPODOC'
      FixedChar = True
      Size = 1
    end
    object qFCFOCODFINALIDADE: TSmallintField
      FieldName = 'CODFINALIDADE'
      Origin = 'BD.FCFO.CODFINALIDADE'
    end
    object qFCFOAGRUPCOB: TStringField
      FieldName = 'AGRUPCOB'
      Origin = 'BD.FCFO.AGRUPCOB'
      FixedChar = True
      Size = 1
    end
    object qFCFOCODCARGO: TStringField
      FieldName = 'CODCARGO'
      Origin = 'BD.FCFO.CODCARGO'
      FixedChar = True
      Size = 3
    end
    object qFCFOCODVINCULO: TStringField
      FieldName = 'CODVINCULO'
      Origin = 'BD.FCFO.CODVINCULO'
      FixedChar = True
      Size = 1
    end
    object qFCFOENDCOBC: TStringField
      FieldName = 'ENDCOBC'
      Origin = 'BD.FCFO.ENDCOBC'
      FixedChar = True
      Size = 1
    end
    object qFCFOCIDENTIDADE: TStringField
      FieldName = 'CIDENTIDADE'
      Origin = 'BD.FCFO.CIDENTIDADE'
      FixedChar = True
    end
    object qFCFOCI_ORGAO: TStringField
      FieldName = 'CI_ORGAO'
      Origin = 'BD.FCFO.CI_ORGAO'
      FixedChar = True
      Size = 10
    end
    object qFCFOCI_UF: TStringField
      FieldName = 'CI_UF'
      Origin = 'BD.FCFO.CI_UF'
      FixedChar = True
      Size = 2
    end
    object qFCFOCODPROF: TIntegerField
      FieldName = 'CODPROF'
      Origin = 'BD.FCFO.CODPROF'
    end
    object qFCFOCODPAGTOGPS: TStringField
      FieldName = 'CODPAGTOGPS'
      Origin = 'BD.FCFO.CODPAGTOGPS'
      FixedChar = True
      Size = 5
    end
    object qFCFOFAXENTREGA: TStringField
      FieldName = 'FAXENTREGA'
      Origin = 'BD.FCFO.FAXENTREGA'
      FixedChar = True
      Size = 15
    end
    object qFCFOEMAILENTREGA: TStringField
      FieldName = 'EMAILENTREGA'
      Origin = 'BD.FCFO.EMAILENTREGA'
      FixedChar = True
      Size = 60
    end
    object qFCFOFAXPGTO: TStringField
      FieldName = 'FAXPGTO'
      Origin = 'BD.FCFO.FAXPGTO'
      FixedChar = True
      Size = 15
    end
    object qFCFOEMAILPGTO: TStringField
      FieldName = 'EMAILPGTO'
      Origin = 'BD.FCFO.EMAILPGTO'
      FixedChar = True
      Size = 60
    end
    object qFCFOSATISFACAO: TIntegerField
      FieldName = 'SATISFACAO'
      Origin = 'BD.FCFO.SATISFACAO'
    end
    object qFCFOVALFRETE: TFloatField
      FieldName = 'VALFRETE'
      Origin = 'BD.FCFO.VALFRETE'
    end
    object qFCFOTPTOMADOR: TSmallintField
      FieldName = 'TPTOMADOR'
      Origin = 'BD.FCFO.TPTOMADOR'
    end
    object qFCFOCONTRIBUINTEISS: TSmallintField
      FieldName = 'CONTRIBUINTEISS'
      Origin = 'BD.FCFO.CONTRIBUINTEISS'
    end
    object qFCFONUMDEPENDENTES: TIntegerField
      FieldName = 'NUMDEPENDENTES'
      Origin = 'BD.FCFO.NUMDEPENDENTES'
    end
    object qFCFOEMPRESA: TStringField
      FieldName = 'EMPRESA'
      Origin = 'BD.FCFO.EMPRESA'
      FixedChar = True
      Size = 60
    end
    object qFCFOESTADOCIVIL: TStringField
      FieldName = 'ESTADOCIVIL'
      Origin = 'BD.FCFO.ESTADOCIVIL'
      FixedChar = True
      Size = 1
    end
    object qFCFOCODCOLCXA: TSmallintField
      FieldName = 'CODCOLCXA'
      Origin = 'BD.FCFO.CODCOLCXA'
    end
    object qFCFOCODCXA: TStringField
      FieldName = 'CODCXA'
      Origin = 'BD.FCFO.CODCXA'
      FixedChar = True
      Size = 10
    end
    object qFCFOPRODUTORRURAL: TStringField
      FieldName = 'PRODUTORRURAL'
      Origin = 'BD.FCFO.PRODUTORRURAL'
      FixedChar = True
      Size = 1
    end
    object qFCFOUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Origin = 'BD.FCFO.USUARIOALTERACAO'
      FixedChar = True
    end
    object qFCFOSUFRAMA: TStringField
      FieldName = 'SUFRAMA'
      Origin = 'BD.FCFO.SUFRAMA'
      FixedChar = True
      Size = 14
    end
    object qFCFOCODMUNICIPIOPGTO: TStringField
      FieldName = 'CODMUNICIPIOPGTO'
      Origin = 'BD.FCFO.CODMUNICIPIOPGTO'
      FixedChar = True
    end
    object qFCFOCODMUNICIPIOENTREGA: TStringField
      FieldName = 'CODMUNICIPIOENTREGA'
      Origin = 'BD.FCFO.CODMUNICIPIOENTREGA'
      FixedChar = True
    end
    object qFCFOORGAOPUBLICO: TSmallintField
      FieldName = 'ORGAOPUBLICO'
      Origin = 'BD.FCFO.ORGAOPUBLICO'
    end
    object qFCFOTELEFONECOMERCIAL: TStringField
      FieldName = 'TELEFONECOMERCIAL'
      Origin = 'BD.FCFO.TELEFONECOMERCIAL'
      FixedChar = True
      Size = 15
    end
    object qFCFOCAIXAPOSTAL: TStringField
      FieldName = 'CAIXAPOSTAL'
      Origin = 'BD.FCFO.CAIXAPOSTAL'
      FixedChar = True
      Size = 10
    end
    object qFCFOCAIXAPOSTALENTREGA: TStringField
      FieldName = 'CAIXAPOSTALENTREGA'
      Origin = 'BD.FCFO.CAIXAPOSTALENTREGA'
      FixedChar = True
      Size = 10
    end
    object qFCFOCAIXAPOSTALPAGAMENTO: TStringField
      FieldName = 'CAIXAPOSTALPAGAMENTO'
      Origin = 'BD.FCFO.CAIXAPOSTALPAGAMENTO'
      FixedChar = True
      Size = 10
    end
    object qFCFOCATEGORIAAUTONOMO: TSmallintField
      FieldName = 'CATEGORIAAUTONOMO'
      Origin = 'BD.FCFO.CATEGORIAAUTONOMO'
    end
    object qFCFOCBOAUTONOMO: TStringField
      FieldName = 'CBOAUTONOMO'
      Origin = 'BD.FCFO.CBOAUTONOMO'
      FixedChar = True
      Size = 10
    end
    object qFCFOCIAUTONOMO: TStringField
      FieldName = 'CIAUTONOMO'
      Origin = 'BD.FCFO.CIAUTONOMO'
      FixedChar = True
      Size = 11
    end
    object qFCFOIDCFO: TIntegerField
      FieldName = 'IDCFO'
      Origin = 'BD.FCFO.IDCFO'
    end
    object qFCFOCODIGOINSS: TStringField
      FieldName = 'CODIGOINSS'
      Origin = 'BD.FCFO.CODIGOINSS'
      FixedChar = True
      Size = 10
    end
    object qFCFOVROUTRASDEDUCOESIRRF: TFloatField
      FieldName = 'VROUTRASDEDUCOESIRRF'
      Origin = 'BD.FCFO.VROUTRASDEDUCOESIRRF'
    end
    object qFCFOCODRECEITA: TStringField
      FieldName = 'CODRECEITA'
      Origin = 'BD.FCFO.CODRECEITA'
      FixedChar = True
      Size = 10
    end
    object qFCFOCEI: TStringField
      FieldName = 'CEI'
      Origin = 'BD.FCFO.CEI'
      FixedChar = True
    end
    object qFCFOOPTANTEPELOSIMPLES: TSmallintField
      FieldName = 'OPTANTEPELOSIMPLES'
      Origin = 'BD.FCFO.OPTANTEPELOSIMPLES'
    end
    object qFCFOTIPORUA: TSmallintField
      FieldName = 'TIPORUA'
      Origin = 'BD.FCFO.TIPORUA'
    end
    object qFCFOTIPOBAIRRO: TSmallintField
      FieldName = 'TIPOBAIRRO'
      Origin = 'BD.FCFO.TIPOBAIRRO'
    end
    object qFCFOREGIMEISS: TStringField
      FieldName = 'REGIMEISS'
      Origin = 'BD.FCFO.REGIMEISS'
      FixedChar = True
      Size = 1
    end
    object qFCFORETENCAOISS: TSmallintField
      FieldName = 'RETENCAOISS'
      Origin = 'BD.FCFO.RETENCAOISS'
    end
    object qFCFODTNASCIMENTO: TDateTimeField
      FieldName = 'DTNASCIMENTO'
      Origin = 'BD.FCFO.DTNASCIMENTO'
    end
    object qFCFOUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.FCFO.USUARIOCRIACAO'
      FixedChar = True
    end
    object qFCFOTIPOOPCOMBUSTIVEL: TSmallintField
      FieldName = 'TIPOOPCOMBUSTIVEL'
      Origin = 'BD.FCFO.TIPOOPCOMBUSTIVEL'
    end
    object qFCFOINSCRESTADUALST: TStringField
      FieldName = 'INSCRESTADUALST'
      Origin = 'BD.FCFO.INSCRESTADUALST'
      FixedChar = True
    end
    object qFCFOLOCALIDADE: TStringField
      FieldName = 'LOCALIDADE'
      Origin = 'BD.FCFO.LOCALIDADE'
      FixedChar = True
      Size = 40
    end
    object qFCFOLOCALIDADEPGTO: TStringField
      FieldName = 'LOCALIDADEPGTO'
      Origin = 'BD.FCFO.LOCALIDADEPGTO'
      FixedChar = True
      Size = 40
    end
    object qFCFOLOCALIDADEENTREGA: TStringField
      FieldName = 'LOCALIDADEENTREGA'
      Origin = 'BD.FCFO.LOCALIDADEENTREGA'
      FixedChar = True
      Size = 40
    end
    object qFCFOTIPORUAPGTO: TSmallintField
      FieldName = 'TIPORUAPGTO'
      Origin = 'BD.FCFO.TIPORUAPGTO'
    end
    object qFCFOTIPORUAENTREGA: TSmallintField
      FieldName = 'TIPORUAENTREGA'
      Origin = 'BD.FCFO.TIPORUAENTREGA'
    end
    object qFCFOTIPOBAIRROPGTO: TSmallintField
      FieldName = 'TIPOBAIRROPGTO'
      Origin = 'BD.FCFO.TIPOBAIRROPGTO'
    end
    object qFCFOTIPOBAIRROENTREGA: TSmallintField
      FieldName = 'TIPOBAIRROENTREGA'
      Origin = 'BD.FCFO.TIPOBAIRROENTREGA'
    end
    object qFCFOPORTE: TSmallintField
      FieldName = 'PORTE'
      Origin = 'BD.FCFO.PORTE'
    end
    object qFCFORAMOATIV: TIntegerField
      FieldName = 'RAMOATIV'
      Origin = 'BD.FCFO.RAMOATIV'
    end
    object qFCFONIT: TStringField
      FieldName = 'NIT'
      Origin = 'BD.FCFO.NIT'
      FixedChar = True
      Size = 15
    end
    object qFCFOCEPCAIXAPOSTAL: TStringField
      FieldName = 'CEPCAIXAPOSTAL'
      Origin = 'BD.FCFO.CEPCAIXAPOSTAL'
      FixedChar = True
      Size = 9
    end
    object qFCFONUMDIASATRASO: TIntegerField
      FieldName = 'NUMDIASATRASO'
      Origin = 'BD.FCFO.NUMDIASATRASO'
    end
    object qFCFOIDPAIS: TSmallintField
      FieldName = 'IDPAIS'
      Origin = 'BD.FCFO.IDPAIS'
    end
    object qFCFOIDPAISPGTO: TSmallintField
      FieldName = 'IDPAISPGTO'
      Origin = 'BD.FCFO.IDPAISPGTO'
    end
    object qFCFOIDPAISENTREGA: TSmallintField
      FieldName = 'IDPAISENTREGA'
      Origin = 'BD.FCFO.IDPAISENTREGA'
    end
    object qFCFOTIPOCONTRIBUINTEINSS: TSmallintField
      FieldName = 'TIPOCONTRIBUINTEINSS'
      Origin = 'BD.FCFO.TIPOCONTRIBUINTEINSS'
    end
    object qFCFONACIONALIDADE: TSmallintField
      FieldName = 'NACIONALIDADE'
      Origin = 'BD.FCFO.NACIONALIDADE'
    end
    object qFCFOCODCOLCFOFISCAL: TSmallintField
      FieldName = 'CODCOLCFOFISCAL'
      Origin = 'BD.FCFO.CODCOLCFOFISCAL'
    end
    object qFCFOIDCFOFISCAL: TIntegerField
      FieldName = 'IDCFOFISCAL'
      Origin = 'BD.FCFO.IDCFOFISCAL'
    end
    object qFCFOEMAILFISCAL: TStringField
      FieldName = 'EMAILFISCAL'
      Origin = 'BD.FCFO.EMAILFISCAL'
      FixedChar = True
      Size = 60
    end
    object qFCFOCALCULAAVP: TSmallintField
      FieldName = 'CALCULAAVP'
      Origin = 'BD.FCFO.CALCULAAVP'
    end
    object qFCFOCODUSUARIOACESSO: TStringField
      FieldName = 'CODUSUARIOACESSO'
      Origin = 'BD.FCFO.CODUSUARIOACESSO'
      FixedChar = True
    end
    object qFCFORECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Origin = 'BD.FCFO.RECCREATEDBY'
      FixedChar = True
      Size = 50
    end
    object qFCFORECCREATEDON: TDateTimeField
      FieldName = 'RECCREATEDON'
      Origin = 'BD.FCFO.RECCREATEDON'
    end
    object qFCFORECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Origin = 'BD.FCFO.RECMODIFIEDBY'
      FixedChar = True
      Size = 50
    end
    object qFCFORECMODIFIEDON: TDateTimeField
      FieldName = 'RECMODIFIEDON'
      Origin = 'BD.FCFO.RECMODIFIEDON'
    end
  end
  object dsFCFO: TDataSource
    DataSet = qFCFO
    Left = 496
    Top = 74
  end
  object qCadastroLiberacao: TQuery
    DatabaseName = 'BD'
    RequestLive = True
    SQL.Strings = (
      
        'SELECT * FROM CRMANALISEFECHAMENTO WHERE CODCOLIGADA = :CODCOLIG' +
        'ADA')
    Left = 399
    Top = 26
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qCadastroLiberacaoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMANALISEFECHAMENTO.CODCOLIGADA'
    end
    object qCadastroLiberacaoCODFILIAL: TIntegerField
      FieldName = 'CODFILIAL'
      Origin = 'BD.CRMANALISEFECHAMENTO.CODFILIAL'
    end
    object qCadastroLiberacaoIDCRMANALISEFECHAMENTO: TIntegerField
      FieldName = 'IDCRMANALISEFECHAMENTO'
      Origin = 'BD.CRMANALISEFECHAMENTO.IDCRMANALISEFECHAMENTO'
    end
    object qCadastroLiberacaoDATAVENCIMENTO: TDateTimeField
      FieldName = 'DATAVENCIMENTO'
      Origin = 'BD.CRMANALISEFECHAMENTO.DATAVENCIMENTO'
    end
    object qCadastroLiberacaoNUMERODOCUMENTO: TStringField
      FieldName = 'NUMERODOCUMENTO'
      Origin = 'BD.CRMANALISEFECHAMENTO.NUMERODOCUMENTO'
      FixedChar = True
      Size = 25
    end
    object qCadastroLiberacaoDATAPREVBAIXA: TDateTimeField
      FieldName = 'DATAPREVBAIXA'
      Origin = 'BD.CRMANALISEFECHAMENTO.DATAPREVBAIXA'
    end
    object qCadastroLiberacaoCODTDO: TStringField
      FieldName = 'CODTDO'
      Origin = 'BD.CRMANALISEFECHAMENTO.CODTDO'
      FixedChar = True
      Size = 25
    end
    object qCadastroLiberacaoCODTB1FLX: TStringField
      FieldName = 'CODTB1FLX'
      Origin = 'BD.CRMANALISEFECHAMENTO.CODTB1FLX'
      FixedChar = True
      Size = 25
    end
    object qCadastroLiberacaoVALORORIGINAL: TFloatField
      FieldName = 'VALORORIGINAL'
      Origin = 'BD.CRMANALISEFECHAMENTO.VALORORIGINAL'
      DisplayFormat = '###,###,##0.00'
    end
    object qCadastroLiberacaoCODCFO: TStringField
      FieldName = 'CODCFO'
      Origin = 'BD.CRMANALISEFECHAMENTO.CODCFO'
      FixedChar = True
      Size = 25
    end
    object qCadastroLiberacaoCODCOLCFO: TStringField
      FieldName = 'CODCOLCFO'
      Origin = 'BD.CRMANALISEFECHAMENTO.CODCOLCFO'
      FixedChar = True
      Size = 25
    end
    object qCadastroLiberacaoDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMANALISEFECHAMENTO.DATACRIACAO'
    end
    object qCadastroLiberacaoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMANALISEFECHAMENTO.USUARIOCRIACAO'
      FixedChar = True
      Size = 40
    end
    object qCadastroLiberacaoIDLAN: TIntegerField
      FieldName = 'IDLAN'
      Origin = 'BD.CRMANALISEFECHAMENTO.IDLAN'
    end
    object qCadastroLiberacaoCODCXAGERENCIAL: TStringField
      FieldName = 'CODCXAGERENCIAL'
      Origin = 'BD.CRMANALISEFECHAMENTO.CODCXAGERENCIAL'
      FixedChar = True
      Size = 10
    end
    object qCadastroLiberacaoCODCCUSTOGERENCIAL: TStringField
      FieldName = 'CODCCUSTOGERENCIAL'
      Origin = 'BD.CRMANALISEFECHAMENTO.CODCCUSTOGERENCIAL'
      FixedChar = True
      Size = 25
    end
    object qCadastroLiberacaoCODCPG: TStringField
      FieldName = 'CODCPG'
      Origin = 'BD.CRMANALISEFECHAMENTO.CODCPG'
      FixedChar = True
      Size = 10
    end
    object qCadastroLiberacaoPAGREC: TIntegerField
      FieldName = 'PAGREC'
      Origin = 'BD.CRMANALISEFECHAMENTO.PAGREC'
    end
    object qCadastroLiberacaoDATAEMISSAO: TDateTimeField
      FieldName = 'DATAEMISSAO'
      Origin = 'BD.CRMANALISEFECHAMENTO.DATAEMISSAO'
    end
  end
  object dsCadastroLiberacao: TDataSource
    DataSet = qCadastroLiberacao
    Left = 398
    Top = 74
  end
  object qTDO: TQuery
    DatabaseName = 'BD2'
    SQL.Strings = (
      'SELECT * FROM FTDO WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 569
    Top = 26
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qTDOCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.FTDO.CODCOLIGADA'
    end
    object qTDOCODTDO: TStringField
      FieldName = 'CODTDO'
      Origin = 'BD.FTDO.CODTDO'
      FixedChar = True
      Size = 10
    end
    object qTDODESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.FTDO.DESCRICAO'
      FixedChar = True
      Size = 40
    end
    object qTDOPAGREC: TSmallintField
      FieldName = 'PAGREC'
      Origin = 'BD.FTDO.PAGREC'
    end
    object qTDOCODCFO: TStringField
      FieldName = 'CODCFO'
      Origin = 'BD.FTDO.CODCFO'
      FixedChar = True
      Size = 25
    end
    object qTDOULTIMONUMERO: TStringField
      FieldName = 'ULTIMONUMERO'
      Origin = 'BD.FTDO.ULTIMONUMERO'
      FixedChar = True
    end
    object qTDOESPECIECNAB: TSmallintField
      FieldName = 'ESPECIECNAB'
      Origin = 'BD.FTDO.ESPECIECNAB'
    end
    object qTDOULTIMONUMEROFAT: TStringField
      FieldName = 'ULTIMONUMEROFAT'
      Origin = 'BD.FTDO.ULTIMONUMEROFAT'
      FixedChar = True
    end
    object qTDOSEPARADORSEQ: TStringField
      FieldName = 'SEPARADORSEQ'
      Origin = 'BD.FTDO.SEPARADORSEQ'
      FixedChar = True
      Size = 1
    end
    object qTDOTIPOSEQ: TStringField
      FieldName = 'TIPOSEQ'
      Origin = 'BD.FTDO.TIPOSEQ'
      FixedChar = True
      Size = 1
    end
    object qTDOCODCOLCFO: TSmallintField
      FieldName = 'CODCOLCFO'
      Origin = 'BD.FTDO.CODCOLCFO'
    end
    object qTDOVENDEDOROBRIG: TSmallintField
      FieldName = 'VENDEDOROBRIG'
      Origin = 'BD.FTDO.VENDEDOROBRIG'
    end
    object qTDOCODMODDOC: TStringField
      FieldName = 'CODMODDOC'
      Origin = 'BD.FTDO.CODMODDOC'
      FixedChar = True
      Size = 2
    end
    object qTDOEDEVOLUCAO: TSmallintField
      FieldName = 'EDEVOLUCAO'
      Origin = 'BD.FTDO.EDEVOLUCAO'
    end
    object qTDOEADIANTAMENTO: TSmallintField
      FieldName = 'EADIANTAMENTO'
      Origin = 'BD.FTDO.EADIANTAMENTO'
    end
    object qTDOBAIXAVEL: TSmallintField
      FieldName = 'BAIXAVEL'
      Origin = 'BD.FTDO.BAIXAVEL'
    end
    object qTDOCODEVENTO: TSmallintField
      FieldName = 'CODEVENTO'
      Origin = 'BD.FTDO.CODEVENTO'
    end
    object qTDOCODEVENTOBX: TSmallintField
      FieldName = 'CODEVENTOBX'
      Origin = 'BD.FTDO.CODEVENTOBX'
    end
    object qTDONUMDOCSEQUENCIAL: TSmallintField
      FieldName = 'NUMDOCSEQUENCIAL'
      Origin = 'BD.FTDO.NUMDOCSEQUENCIAL'
    end
    object qTDOUSARPARAMETROSGERAIS: TSmallintField
      FieldName = 'USARPARAMETROSGERAIS'
      Origin = 'BD.FTDO.USARPARAMETROSGERAIS'
    end
    object qTDOGERAREXTCOMPNABAIXA: TSmallintField
      FieldName = 'GERAREXTCOMPNABAIXA'
      Origin = 'BD.FTDO.GERAREXTCOMPNABAIXA'
    end
    object qTDOCODEVENTOBXCONT: TSmallintField
      FieldName = 'CODEVENTOBXCONT'
      Origin = 'BD.FTDO.CODEVENTOBXCONT'
    end
    object qTDOALIQUOTAIRRF: TFloatField
      FieldName = 'ALIQUOTAIRRF'
      Origin = 'BD.FTDO.ALIQUOTAIRRF'
    end
    object qTDOCONSIDERARNORAZAO: TSmallintField
      FieldName = 'CONSIDERARNORAZAO'
      Origin = 'BD.FTDO.CONSIDERARNORAZAO'
    end
    object qTDODATAGERACAOIRRF: TSmallintField
      FieldName = 'DATAGERACAOIRRF'
      Origin = 'BD.FTDO.DATAGERACAOIRRF'
    end
    object qTDONAOCONTABILIZABX0: TSmallintField
      FieldName = 'NAOCONTABILIZABX0'
      Origin = 'BD.FTDO.NAOCONTABILIZABX0'
    end
    object qTDOAPLICFORMULA: TStringField
      FieldName = 'APLICFORMULA'
      Origin = 'BD.FTDO.APLICFORMULA'
      FixedChar = True
      Size = 1
    end
    object qTDODFFORMULAJUROS: TStringField
      FieldName = 'DFFORMULAJUROS'
      Origin = 'BD.FTDO.DFFORMULAJUROS'
      FixedChar = True
      Size = 8
    end
    object qTDODFFORMULADESCONTO: TStringField
      FieldName = 'DFFORMULADESCONTO'
      Origin = 'BD.FTDO.DFFORMULADESCONTO'
      FixedChar = True
      Size = 8
    end
    object qTDODFFORMULAMULTA: TStringField
      FieldName = 'DFFORMULAMULTA'
      Origin = 'BD.FTDO.DFFORMULAMULTA'
      FixedChar = True
      Size = 8
    end
    object qTDODFFORMULACAPITALIZACAO: TStringField
      FieldName = 'DFFORMULACAPITALIZACAO'
      Origin = 'BD.FTDO.DFFORMULACAPITALIZACAO'
      FixedChar = True
      Size = 8
    end
    object qTDODFFORMULAVALOROP1: TStringField
      FieldName = 'DFFORMULAVALOROP1'
      Origin = 'BD.FTDO.DFFORMULAVALOROP1'
      FixedChar = True
      Size = 8
    end
    object qTDODFFORMULAVALOROP2: TStringField
      FieldName = 'DFFORMULAVALOROP2'
      Origin = 'BD.FTDO.DFFORMULAVALOROP2'
      FixedChar = True
      Size = 8
    end
    object qTDODFFORMULAVALOROP3: TStringField
      FieldName = 'DFFORMULAVALOROP3'
      Origin = 'BD.FTDO.DFFORMULAVALOROP3'
      FixedChar = True
      Size = 8
    end
    object qTDODFFORMULAVALOROP4: TStringField
      FieldName = 'DFFORMULAVALOROP4'
      Origin = 'BD.FTDO.DFFORMULAVALOROP4'
      FixedChar = True
      Size = 8
    end
    object qTDODFFORMULAVALOROP5: TStringField
      FieldName = 'DFFORMULAVALOROP5'
      Origin = 'BD.FTDO.DFFORMULAVALOROP5'
      FixedChar = True
      Size = 8
    end
    object qTDODFFORMULAVALOROP6: TStringField
      FieldName = 'DFFORMULAVALOROP6'
      Origin = 'BD.FTDO.DFFORMULAVALOROP6'
      FixedChar = True
      Size = 8
    end
    object qTDODFFORMULAVALOROP7: TStringField
      FieldName = 'DFFORMULAVALOROP7'
      Origin = 'BD.FTDO.DFFORMULAVALOROP7'
      FixedChar = True
      Size = 8
    end
    object qTDODFFORMULAVALOROP8: TStringField
      FieldName = 'DFFORMULAVALOROP8'
      Origin = 'BD.FTDO.DFFORMULAVALOROP8'
      FixedChar = True
      Size = 8
    end
    object qTDOSERIEDOCUMENTO: TStringField
      FieldName = 'SERIEDOCUMENTO'
      Origin = 'BD.FTDO.SERIEDOCUMENTO'
      FixedChar = True
      Size = 8
    end
    object qTDODESVINCBXDACOMPENSACAO: TSmallintField
      FieldName = 'DESVINCBXDACOMPENSACAO'
      Origin = 'BD.FTDO.DESVINCBXDACOMPENSACAO'
    end
    object qTDOCONSISTECLIFOR: TSmallintField
      FieldName = 'CONSISTECLIFOR'
      Origin = 'BD.FTDO.CONSISTECLIFOR'
    end
    object qTDOGERANUMDOC: TIntegerField
      FieldName = 'GERANUMDOC'
      Origin = 'BD.FTDO.GERANUMDOC'
    end
    object qTDOCODEVENTOCRT: TSmallintField
      FieldName = 'CODEVENTOCRT'
      Origin = 'BD.FTDO.CODEVENTOCRT'
    end
    object qTDOCODEVENTOBXACORDO: TSmallintField
      FieldName = 'CODEVENTOBXACORDO'
      Origin = 'BD.FTDO.CODEVENTOBXACORDO'
    end
    object qTDOCODEVENTOGERADOACORDO: TSmallintField
      FieldName = 'CODEVENTOGERADOACORDO'
      Origin = 'BD.FTDO.CODEVENTOGERADOACORDO'
    end
    object qTDOCALCULAAVP: TSmallintField
      FieldName = 'CALCULAAVP'
      Origin = 'BD.FTDO.CALCULAAVP'
    end
    object qTDOREUTILIZACAO: TIntegerField
      FieldName = 'REUTILIZACAO'
      Origin = 'BD.FTDO.REUTILIZACAO'
    end
    object qTDORECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Origin = 'BD.FTDO.RECCREATEDBY'
      FixedChar = True
      Size = 50
    end
    object qTDORECCREATEDON: TDateTimeField
      FieldName = 'RECCREATEDON'
      Origin = 'BD.FTDO.RECCREATEDON'
    end
    object qTDORECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Origin = 'BD.FTDO.RECMODIFIEDBY'
      FixedChar = True
      Size = 50
    end
    object qTDORECMODIFIEDON: TDateTimeField
      FieldName = 'RECMODIFIEDON'
      Origin = 'BD.FTDO.RECMODIFIEDON'
    end
  end
  object dsTDO: TDataSource
    DataSet = qTDO
    Left = 568
    Top = 74
  end
  object qFTB1: TQuery
    DatabaseName = 'BD2'
    SQL.Strings = (
      'SELECT * FROM FTB1 WHERE CODCOLIGADA = :CODCOLIGADA')
    Left = 637
    Top = 26
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qFTB1CODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.FTB1.CODCOLIGADA'
    end
    object qFTB1CODTB1FLX: TStringField
      FieldName = 'CODTB1FLX'
      Origin = 'BD.FTB1.CODTB1FLX'
      FixedChar = True
      Size = 25
    end
    object qFTB1DESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD.FTB1.DESCRICAO'
      FixedChar = True
      Size = 40
    end
    object qFTB1CAMPOLIVRE: TStringField
      FieldName = 'CAMPOLIVRE'
      Origin = 'BD.FTB1.CAMPOLIVRE'
      FixedChar = True
      Size = 255
    end
    object qFTB1CODDEPARTAMENTO: TStringField
      FieldName = 'CODDEPARTAMENTO'
      Origin = 'BD.FTB1.CODDEPARTAMENTO'
      FixedChar = True
      Size = 25
    end
    object qFTB1CODCCUSTO: TStringField
      FieldName = 'CODCCUSTO'
      Origin = 'BD.FTB1.CODCCUSTO'
      FixedChar = True
      Size = 25
    end
    object qFTB1CODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
      Origin = 'BD.FTB1.CODFILIAL'
    end
    object qFTB1DESCONTO: TFloatField
      FieldName = 'DESCONTO'
      Origin = 'BD.FTB1.DESCONTO'
    end
    object qFTB1CODEVENTO: TSmallintField
      FieldName = 'CODEVENTO'
      Origin = 'BD.FTB1.CODEVENTO'
    end
    object qFTB1CODEVENTOBX: TSmallintField
      FieldName = 'CODEVENTOBX'
      Origin = 'BD.FTB1.CODEVENTOBX'
    end
    object qFTB1CODEVENTOBXCONT: TSmallintField
      FieldName = 'CODEVENTOBXCONT'
      Origin = 'BD.FTB1.CODEVENTOBXCONT'
    end
    object qFTB1CODEVENTOXCX: TSmallintField
      FieldName = 'CODEVENTOXCX'
      Origin = 'BD.FTB1.CODEVENTOXCX'
    end
    object qFTB1PERMITELANC: TSmallintField
      FieldName = 'PERMITELANC'
      Origin = 'BD.FTB1.PERMITELANC'
    end
    object qFTB1ATIVO: TSmallintField
      FieldName = 'ATIVO'
      Origin = 'BD.FTB1.ATIVO'
    end
    object qFTB1CODBENEFICIO: TStringField
      FieldName = 'CODBENEFICIO'
      Origin = 'BD.FTB1.CODBENEFICIO'
      FixedChar = True
      Size = 10
    end
    object qFTB1CODEVENTOCRT: TSmallintField
      FieldName = 'CODEVENTOCRT'
      Origin = 'BD.FTB1.CODEVENTOCRT'
    end
    object qFTB1CODEVENTOBXACORDO: TSmallintField
      FieldName = 'CODEVENTOBXACORDO'
      Origin = 'BD.FTB1.CODEVENTOBXACORDO'
    end
    object qFTB1CODEVENTOGERADOACORDO: TSmallintField
      FieldName = 'CODEVENTOGERADOACORDO'
      Origin = 'BD.FTB1.CODEVENTOGERADOACORDO'
    end
    object qFTB1RECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Origin = 'BD.FTB1.RECCREATEDBY'
      FixedChar = True
      Size = 50
    end
    object qFTB1RECCREATEDON: TDateTimeField
      FieldName = 'RECCREATEDON'
      Origin = 'BD.FTB1.RECCREATEDON'
    end
    object qFTB1RECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Origin = 'BD.FTB1.RECMODIFIEDBY'
      FixedChar = True
      Size = 50
    end
    object qFTB1RECMODIFIEDON: TDateTimeField
      FieldName = 'RECMODIFIEDON'
      Origin = 'BD.FTB1.RECMODIFIEDON'
    end
  end
  object dsFTB1: TDataSource
    DataSet = qFTB1
    Left = 636
    Top = 74
  end
  object qLiberacao: TQuery
    AfterOpen = qLiberacaoAfterOpen
    AfterScroll = qLiberacaoAfterScroll
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.*,'
      '       B.NOME,'
      '       C.DESCRICAO,'
      '       D.DESCRICAO DESCRICAOTIPODOC  '
      
        '  FROM CRMANALISEFECHAMENTO A LEFT OUTER JOIN FTB1 C ON A.CODCOL' +
        'IGADA = C.CODCOLIGADA AND A.CODTB1FLX = C.CODTB1FLX LEFT OUTER J' +
        'OIN FTDO D ON A.CODCOLIGADA = D.CODCOLIGADA AND A.CODTDO = D.COD' +
        'TDO,'
      '       FCFO B'
      '  WHERE ((A.CODCOLIGADA = B.CODCOLIGADA) OR (B.CODCOLIGADA = 0))'
      '    AND A.CODCFO = B.CODCFO'
      '    AND A.CODCOLIGADA = :CODCOLIGADA'
      '')
    Left = 288
    Top = 26
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qLiberacaoCODCOLIGADA: TIntegerField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Origin = 'BD.CRMANALISEFECHAMENTO.CODCOLIGADA'
    end
    object qLiberacaoCODFILIAL: TIntegerField
      Tag = 1
      DisplayLabel = 'Filial'
      FieldName = 'CODFILIAL'
      Origin = 'BD.CRMANALISEFECHAMENTO.CODFILIAL'
    end
    object qLiberacaoIDCRMANALISEFECHAMENTO: TIntegerField
      FieldName = 'IDCRMANALISEFECHAMENTO'
      Origin = 'BD.CRMANALISEFECHAMENTO.IDCRMANALISEFECHAMENTO'
    end
    object qLiberacaoDATAVENCIMENTO: TDateTimeField
      Tag = 1
      DisplayLabel = 'Data Vencimento'
      FieldName = 'DATAVENCIMENTO'
      Origin = 'BD.CRMANALISEFECHAMENTO.DATAVENCIMENTO'
    end
    object qLiberacaoNUMERODOCUMENTO: TStringField
      Tag = 1
      DisplayLabel = 'N'#186' Documento'
      FieldName = 'NUMERODOCUMENTO'
      Origin = 'BD.CRMANALISEFECHAMENTO.NUMERODOCUMENTO'
      FixedChar = True
      Size = 25
    end
    object qLiberacaoDATAPREVBAIXA: TDateTimeField
      FieldName = 'DATAPREVBAIXA'
      Origin = 'BD.CRMANALISEFECHAMENTO.DATAPREVBAIXA'
    end
    object qLiberacaoCODTDO: TStringField
      FieldName = 'CODTDO'
      Origin = 'BD.CRMANALISEFECHAMENTO.CODTDO'
      FixedChar = True
      Size = 25
    end
    object qLiberacaoCODTB1FLX: TStringField
      FieldName = 'CODTB1FLX'
      Origin = 'BD.CRMANALISEFECHAMENTO.CODTB1FLX'
      FixedChar = True
      Size = 25
    end
    object qLiberacaoVALORORIGINAL: TFloatField
      Tag = 1
      DisplayLabel = 'Valor'
      FieldName = 'VALORORIGINAL'
      Origin = 'BD.CRMANALISEFECHAMENTO.VALORORIGINAL'
      DisplayFormat = '###,###,##0.00'
    end
    object qLiberacaoCODCFO: TStringField
      FieldName = 'CODCFO'
      Origin = 'BD.CRMANALISEFECHAMENTO.CODCFO'
      FixedChar = True
      Size = 25
    end
    object qLiberacaoCODCOLCFO: TStringField
      FieldName = 'CODCOLCFO'
      Origin = 'BD.CRMANALISEFECHAMENTO.CODCOLCFO'
      FixedChar = True
      Size = 25
    end
    object qLiberacaoDATACRIACAO: TDateTimeField
      FieldName = 'DATACRIACAO'
      Origin = 'BD.CRMANALISEFECHAMENTO.DATACRIACAO'
    end
    object qLiberacaoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Origin = 'BD.CRMANALISEFECHAMENTO.USUARIOCRIACAO'
      FixedChar = True
      Size = 40
    end
    object qLiberacaoNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Origin = 'BD.FCFO.NOME'
      FixedChar = True
      Size = 60
    end
    object qLiberacaoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Plano Financeiro'
      FieldName = 'DESCRICAO'
      Origin = 'BD.FTB1.DESCRICAO'
      FixedChar = True
      Size = 40
    end
    object qLiberacaoDESCRICAOTIPODOC: TStringField
      Tag = 1
      DisplayLabel = 'Tipo Documento'
      FieldName = 'DESCRICAOTIPODOC'
      Origin = 'BD.FTDO.DESCRICAO'
      FixedChar = True
      Size = 40
    end
    object qLiberacaoIDLAN: TIntegerField
      DisplayLabel = 'Liberado'
      FieldName = 'IDLAN'
    end
    object qLiberacaoTIPO: TStringField
      FieldName = 'TIPO'
      FixedChar = True
      Size = 1
    end
    object qLiberacaoCODCPG: TStringField
      FieldName = 'CODCPG'
      FixedChar = True
      Size = 5
    end
    object qLiberacaoPAGREC: TIntegerField
      FieldName = 'PAGREC'
    end
    object qLiberacaoDATAEMISSAO: TDateTimeField
      FieldName = 'DATAEMISSAO'
    end
    object qLiberacaoIDCRMANALISEFECHAMENTOPAI: TIntegerField
      FieldName = 'IDCRMANALISEFECHAMENTOPAI'
    end
    object qLiberacaoOBSERVACAOPRODUTO: TStringField
      Tag = 1
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OBSERVACAOPRODUTO'
      Size = 100
    end
  end
  object qAux: TQuery
    DatabaseName = 'BD'
    Left = 507
    Top = 148
  end
  object qFilial: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      
        'SELECT CODFILIAL, NOMEFANTASIA FROM GFILIAL WHERE CODCOLIGADA = ' +
        ':CODCOLIGADA')
    Left = 809
    Top = 26
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qFilialCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
      Origin = 'BD.GFILIAL.CODFILIAL'
    end
    object qFilialNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Origin = 'BD.GFILIAL.NOMEFANTASIA'
      FixedChar = True
      Size = 100
    end
  end
  object dsFilial: TDataSource
    DataSet = qFilial
    Left = 808
    Top = 74
  end
  object qAux2: TQuery
    DatabaseName = 'BD'
    Left = 571
    Top = 148
  end
  object qAuxAlias2: TQuery
    DatabaseName = 'BD2'
    Left = 443
    Top = 148
  end
  object dsFCXA: TDataSource
    DataSet = qFCXA
    Left = 696
    Top = 72
  end
  object qFCXA: TQuery
    DatabaseName = 'BD2'
    SQL.Strings = (
      'SELECT CODCXA, DESCRICAO'
      'FROM FCXA'
      'WHERE CODCOLIGADA = :CODCOLIGADA AND ATIVA = 1'
      'ORDER BY DESCRICAO')
    Left = 696
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qFCXACODCXA: TStringField
      FieldName = 'CODCXA'
      Origin = 'BD2.FCXA.CODCXA'
      FixedChar = True
      Size = 10
    end
    object qFCXADESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Origin = 'BD2.FCXA.DESCRICAO'
      FixedChar = True
      Size = 100
    end
  end
  object dsGCCUSTO: TDataSource
    DataSet = qGCCUSTO
    Left = 755
    Top = 72
  end
  object qGCCUSTO: TQuery
    DatabaseName = 'BD2'
    SQL.Strings = (
      'SELECT CODCCUSTO, NOME'
      'FROM GCCUSTO'
      'WHERE CODCOLIGADA = :CODCOLIGADA AND ATIVO = '#39'T'#39
      'ORDER BY NOME')
    Left = 755
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qGCCUSTOCODCCUSTO: TStringField
      FieldName = 'CODCCUSTO'
      Origin = 'BD2.GCCUSTO.CODCCUSTO'
      FixedChar = True
      Size = 25
    end
    object qGCCUSTONOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD2.GCCUSTO.NOME'
      FixedChar = True
      Size = 60
    end
  end
  object pprRelLiberacao: TppReport
    AutoStop = False
    DataPipeline = ppdbRelLiberacao
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.Orientation = poLandscape
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 210000
    PrinterSetup.mmPaperWidth = 297000
    PrinterSetup.PaperSize = 9
    Units = utMillimeters
    AllowPrintToArchive = True
    AllowPrintToFile = True
    DeviceType = 'Screen'
    EmailSettings.ReportFormat = 'PDF'
    OutlineSettings.CreateNode = False
    OutlineSettings.CreatePageNodes = False
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PDFSettings.EmbedFontOptions = []
    PreviewFormSettings.WindowState = wsMaximized
    PreviewFormSettings.ZoomSetting = zs100Percent
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 322
    Top = 216
    Version = '11.06'
    mmColumnWidth = 0
    DataPipelineName = 'ppdbRelLiberacao'
    object ppHeaderBand2: TppHeaderBand
      BeforeGenerate = ppHeaderBand2BeforeGenerate
      mmBottomOffset = 0
      mmHeight = 47625
      mmPrintPosition = 0
      object ppShape12: TppShape
        UserName = 'Shape4'
        ParentWidth = True
        mmHeight = 25929
        mmLeft = 0
        mmTop = 0
        mmWidth = 284300
        BandType = 0
      end
      object ppLabel3: TppLabel
        UserName = 'Label1'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Relat'#243'rio de Libera'#231#245'es Gerenciais'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 14
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 5821
        mmLeft = 2646
        mmTop = 8996
        mmWidth = 246592
        BandType = 0
      end
      object ppLabel24: TppLabel
        UserName = 'Label9'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Data - '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 255588
        mmTop = 4498
        mmWidth = 8731
        BandType = 0
      end
      object ppSystemVariable4: TppSystemVariable
        UserName = 'SystemVariable1'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 264848
        mmTop = 4498
        mmWidth = 14023
        BandType = 0
      end
      object ppLabel25: TppLabel
        UserName = 'Label10'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Hora - '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 255588
        mmTop = 11377
        mmWidth = 8996
        BandType = 0
      end
      object ppSystemVariable5: TppSystemVariable
        UserName = 'SystemVariable2'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        VarType = vtTime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 264848
        mmTop = 11377
        mmWidth = 11113
        BandType = 0
      end
      object ppLabel26: TppLabel
        UserName = 'Label14'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'P'#225'gina - '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 255323
        mmTop = 17992
        mmWidth = 11906
        BandType = 0
      end
      object ppSystemVariable6: TppSystemVariable
        UserName = 'SystemVariable3'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        VarType = vtPageNo
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 267759
        mmTop = 17992
        mmWidth = 1588
        BandType = 0
      end
      object ppShape13: TppShape
        UserName = 'Shape2'
        Brush.Style = bsClear
        mmHeight = 9790
        mmLeft = 0
        mmTop = 30692
        mmWidth = 47890
        BandType = 0
      end
      object ppLabel27: TppLabel
        UserName = 'Label19'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Per'#237'odo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        TextAlignment = taCentered
        mmHeight = 4233
        mmLeft = 1323
        mmTop = 28310
        mmWidth = 15610
        BandType = 0
      end
      object pplbPeriodo2: TppLabel
        UserName = 'Label201'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = '00/00/0000 '#224' 00/00/00000'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = []
        TextAlignment = taCentered
        mmHeight = 3598
        mmLeft = 2381
        mmTop = 34131
        mmWidth = 43127
        BandType = 0
      end
      object ppLabel31: TppLabel
        UserName = 'Label31'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Liberado'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3810
        mmLeft = 2646
        mmTop = 42863
        mmWidth = 13462
        BandType = 0
      end
      object ppLabel32: TppLabel
        UserName = 'Label32'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Coligada'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3810
        mmLeft = 20638
        mmTop = 42863
        mmWidth = 13462
        BandType = 0
      end
      object ppLabel33: TppLabel
        UserName = 'Label33'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Filial'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3810
        mmLeft = 38629
        mmTop = 42863
        mmWidth = 7281
        BandType = 0
      end
      object ppLabel34: TppLabel
        UserName = 'Label34'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Nome'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3810
        mmLeft = 51329
        mmTop = 42863
        mmWidth = 8848
        BandType = 0
      end
      object ppLabel35: TppLabel
        UserName = 'Label35'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'N'#186' Documento'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3810
        mmLeft = 111654
        mmTop = 42863
        mmWidth = 21844
        BandType = 0
      end
      object ppLabel36: TppLabel
        UserName = 'Label36'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Valor'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3810
        mmLeft = 140229
        mmTop = 42863
        mmWidth = 7959
        BandType = 0
      end
      object ppLabel37: TppLabel
        UserName = 'Label37'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Vencimento'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3810
        mmLeft = 166159
        mmTop = 42863
        mmWidth = 18076
        BandType = 0
      end
      object ppLabel38: TppLabel
        UserName = 'Label38'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Plano Financeiro'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3810
        mmLeft = 189442
        mmTop = 42863
        mmWidth = 25696
        BandType = 0
      end
      object ppLabel39: TppLabel
        UserName = 'Label39'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Tipo Documento'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3810
        mmLeft = 236538
        mmTop = 42863
        mmWidth = 25146
        BandType = 0
      end
    end
    object ppDetailBand2: TppDetailBand
      BeforeGenerate = ppDetailBand2BeforeGenerate
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 5292
      mmPrintPosition = 0
      object ppDBText11: TppDBText
        UserName = 'DBText11'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'CODCOLIGADA'
        DataPipeline = ppdbRelLiberacao
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbRelLiberacao'
        mmHeight = 3175
        mmLeft = 20638
        mmTop = 1058
        mmWidth = 13494
        BandType = 4
      end
      object ppDBText12: TppDBText
        UserName = 'DBText12'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'CODFILIAL'
        DataPipeline = ppdbRelLiberacao
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbRelLiberacao'
        mmHeight = 3175
        mmLeft = 38629
        mmTop = 1058
        mmWidth = 7408
        BandType = 4
      end
      object ppDBText13: TppDBText
        UserName = 'DBText13'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'NOME'
        DataPipeline = ppdbRelLiberacao
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbRelLiberacao'
        mmHeight = 3175
        mmLeft = 51329
        mmTop = 1058
        mmWidth = 54769
        BandType = 4
      end
      object ppDBText14: TppDBText
        UserName = 'DBText14'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'NUMERODOCUMENTO'
        DataPipeline = ppdbRelLiberacao
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbRelLiberacao'
        mmHeight = 3175
        mmLeft = 111654
        mmTop = 1058
        mmWidth = 21960
        BandType = 4
      end
      object ppDBText15: TppDBText
        UserName = 'DBText15'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'VALORORIGINAL'
        DataPipeline = ppdbRelLiberacao
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbRelLiberacao'
        mmHeight = 3175
        mmLeft = 140229
        mmTop = 1058
        mmWidth = 21167
        BandType = 4
      end
      object ppDBText16: TppDBText
        UserName = 'DBText16'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'DATAVENCIMENTO'
        DataPipeline = ppdbRelLiberacao
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbRelLiberacao'
        mmHeight = 3175
        mmLeft = 166159
        mmTop = 1058
        mmWidth = 17992
        BandType = 4
      end
      object ppDBText18: TppDBText
        UserName = 'DBText18'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'DESCRICAO'
        DataPipeline = ppdbRelLiberacao
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbRelLiberacao'
        mmHeight = 3175
        mmLeft = 189442
        mmTop = 1058
        mmWidth = 44715
        BandType = 4
      end
      object ppDBText17: TppDBText
        UserName = 'DBText17'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'DESCRICAOTIPODOC'
        DataPipeline = ppdbRelLiberacao
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbRelLiberacao'
        mmHeight = 3175
        mmLeft = 236538
        mmTop = 1058
        mmWidth = 45244
        BandType = 4
      end
      object pplbLiberado: TppLabel
        UserName = 'lbLiberado'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'SIM'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3260
        mmLeft = 2646
        mmTop = 1058
        mmWidth = 5038
        BandType = 4
      end
    end
    object ppFooterBand2: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 6085
      mmPrintPosition = 0
      object ppLabel30: TppLabel
        UserName = 'Label401'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'CRM Intelligence Services'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clAppWorkSpace
        Font.Name = 'verdana'
        Font.Size = 7
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 0
        mmTop = 2645
        mmWidth = 284428
        BandType = 8
      end
    end
    object ppSummaryBand2: TppSummaryBand
      AlignToBottom = False
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppParameterList2: TppParameterList
    end
  end
  object ppdbRelLiberacao: TppDBPipeline
    DataSource = dsLiberacao
    UserName = 'dbRelLiberacao'
    Left = 232
    Top = 216
  end
  object dsTCPG: TDataSource
    DataSet = qTCPG
    Left = 860
    Top = 72
  end
  object qTCPG: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT CODCPG, NOME '
      '  FROM TCPG '
      ' WHERE INATIVO = 0 '
      '   AND CODCOLIGADA = :CODCOLIGADA '
      'ORDER BY CODCPG')
    Left = 860
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qTCPGCODCPG: TStringField
      FieldName = 'CODCPG'
      Origin = 'BD2.TCPG.CODCPG'
      FixedChar = True
      Size = 5
    end
    object qTCPGNOME: TStringField
      FieldName = 'NOME'
      Origin = 'BD2.TCPG.NOME'
      FixedChar = True
      Size = 100
    end
  end
  object qVisaoResumo: TQuery
    AfterOpen = qVisaoResumoAfterOpen
    OnCalcFields = qVisaoResumoCalcFields
    DatabaseName = 'BD'
    SQL.Strings = (
      'SELECT A.CODCFO,'
      '       A.CODCOLCFO,'
      '       A.NOME,'
      '       SUM(A.QTDEPESAGEM) QTDEPESAGEM, '
      '       SUM(A.VALORPESAGEM) VALORPESAGEM, '
      '       SUM(A.QTDECOMNOTA) QTDECOMNOTA, '
      '       SUM(A.VALORCOMNOTA) VALORCOMNOTA,'
      '       SUM(A.QTDEFRETE) QTDEFRETE, '
      '       SUM(A.VALORFRETE) VALORFRETE,'
      '       SUM(A.QTDEPESAGEM_COMPRA) QTDEPESAGEM_COMPRA, '
      '       SUM(A.VALORPESAGEM_COMPRA) VALORPESAGEM_COMPRA,'
      '       SUM(A.QTDEPESAGEM) - SUM(A.QTDECOMNOTA) QTDEDIFERENCA,'
      '       SUM(A.VALORPESAGEM) - SUM(A.VALORCOMNOTA) VALORDIFERENCA,'
      '       MAX(A.CODCXAGERENCIAL) CODCXAGERENCIAL,       '
      '       MAX(A.CODCPG) CODCPG,       '
      '       MAX(A.CODCCUSTOGERENCIAL) CODCCUSTOGERENCIAL       '
      'FROM ('
      ''
      'SELECT A.CODCOLIGADA, '
      '       A.CODCFO , '
      '       A.CODCOLCFO,'
      '       E.NOME, '
      
        '       CAST(SUM(C.PESOLIQUIDOTOTAL / 1000) AS FLOAT) QTDEPESAGEM' +
        ' ,'
      
        '       CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * isnull(G.VROP2, 0)' +
        ') AS FLOAT) as VALORPESAGEM,'
      '       CAST(0 AS FLOAT) QTDECOMNOTA,'
      '       CAST(0 AS FLOAT) VALORCOMNOTA,'
      '       CAST(0 AS FLOAT) QTDEPESAGEM_COMPRA,'
      '       CAST(0 AS FLOAT) VALORPESAGEM_COMPRA,'
      '       CAST(0 AS FLOAT) QTDEFRETE,'
      '       CAST(0 AS FLOAT) VALORFRETE,'
      '       MAX(F.CODCXAGERENCIAL) CODCXAGERENCIAL,       '
      '       MAX(A.CODCPG) CODCPG,  '
      '       MAX(F.CODCCUSTOGERENCIAL) CODCCUSTOGERENCIAL     '
      
        'FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, FC' +
        'FO E, CRMINDEX F , CRMITMINDEX G'
      'WHERE A.CODCOLIGADA = B.CODCOLIGADA '
      '  AND A.IDMOV = B.IDMOV '
      '  AND B.CODCOLIGADA = C.CODCOLIGADA '
      '  AND B.IDPESAGEM = C.IDPESAGEM '
      '  AND B.IDPRD = D.IDPRD '
      '  AND B.CODCOLIGADA = D.CODCOLIGADA '
      '  AND A.CODCFO = E.CODCFO '
      '  AND A.CODCOLCFO = E.CODCOLIGADA '
      '  AND A.CODCFO = F.CODCFO '
      '  AND A.CODCOLIGADA = F.CODCOLIGADA '
      '  AND F.CODCOLIGADA = G.CODCOLIGADA '
      '  AND F.IDINDEX = G.IDINDEX '
      '  AND G.CODCOLIGADA = C.CODCOLIGADA '
      '  AND G.IDPRD = C.IDPRD '
      '  AND C.DATACRIACAO BETWEEN :DATAINICIAL AND :DATAFINAL'
      '  AND C.STATUS <> '#39'2'#39
      'GROUP BY A.CODCOLIGADA, '
      '       A.CODCFO , '
      '       E.NOME,'
      '       A.CODCOLCFO'
      '       '
      'UNION  '
      ''
      'SELECT A.CODCOLIGADA,'
      '       D.CODCFO, '
      '       A.CODCOLCFO,'
      '       D.NOME, '
      '       NULL QTDEPESAGEM,'
      '       NULL VALORPESAGEM,'
      '       SUM(B.QUANTIDADE) QTDECOMNOTA,'
      '       SUM(B.VALORTOTALITEM) VALORCOMNOTA,'
      '       3.56 QTDEPESAGEM_COMPRA,'
      '       4.98 VALORPESAGEM_COMPRA,'
      '       3.55 QTDEFRETE,'
      '       2.34 VALORFRETE,'
      '       NULL CODCXAGERENCIAL,       '
      '       NULL CODCPG,  '
      '       NULL CODCCUSTOGERENCIAL       '
      'FROM TMOV A, TITMMOV B, TPRD C,  FCFO D '
      'WHERE A.CODCOLIGADA = B.CODCOLIGADA'
      '  AND A.IDMOV = B.IDMOV '
      '  AND B.CODCOLIGADA = C.CODCOLIGADA '
      '  AND B.IDPRD = C.IDPRD'
      '  AND A.CODCOLCFO = D.CODCOLIGADA'
      '  AND A.CODCFO = D.CODCFO'
      '  AND A.CODFILIAL IN (1,5) '
      '  AND A.CODCOLIGADA = :CODCOLIGADA '
      '  AND A.DATAEMISSAO BETWEEN :DATAINICIAL AND :DATAFINAL'
      
        '  AND A.CODTMV IN ('#39'2.2.12'#39', '#39'2.2.10'#39', '#39'2.2.21'#39','#39'2.2.30'#39','#39'2.2.31' +
        #39')  '
      '  AND A.STATUS <> '#39'C'#39'   '
      
        '  AND A.IDMOV NOT IN (SELECT IDMOVDESTINO FROM TMOVRELAC WHERE T' +
        'IPORELAC = '#39'V'#39')'
      'GROUP BY A.CODCOLIGADA, D.CODCFO, A.CODCOLCFO, D.NOME'
      '--ORDER BY D.CODCFO, C.CODIGOPRD'
      '  '
      ') A'
      'WHERE A.NOME LIKE '#39'%ARTEC%'#39
      'GROUP BY A.CODCFO, A.CODCOLCFO, A.NOME'
      'ORDER BY 2 ')
    Left = 56
    Top = 24
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end>
    object qVisaoResumoPORC_PESAGEM: TFloatField
      Tag = 1
      DisplayLabel = '% Pesagem'
      FieldKind = fkCalculated
      FieldName = 'PORC_PESAGEM'
      DisplayFormat = '###,###,##0.00'
      Calculated = True
    end
    object qVisaoResumoPORC_VALOR: TFloatField
      Tag = 1
      DisplayLabel = '% Valor'
      FieldKind = fkCalculated
      FieldName = 'PORC_VALOR'
      DisplayFormat = '###,###,##0.00'
      Calculated = True
    end
    object qVisaoResumoCODCFO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qVisaoResumoCODCOLCFO: TSmallintField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLCFO'
    end
    object qVisaoResumoNOME: TStringField
      Tag = 1
      DisplayLabel = 'Cliente'
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qVisaoResumoQTDEPESAGEM: TFloatField
      Tag = 1
      DisplayLabel = 'Qtde Pesagem'
      FieldName = 'QTDEPESAGEM'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoResumoVALORPESAGEM: TFloatField
      Tag = 1
      DisplayLabel = 'Valor Pesagem'
      FieldName = 'VALORPESAGEM'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoResumoQTDECOMNOTA: TFloatField
      Tag = 1
      DisplayLabel = 'Qtde Faturada'
      FieldName = 'QTDECOMNOTA'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoResumoVALORCOMNOTA: TFloatField
      Tag = 1
      DisplayLabel = 'Valor Faturado'
      FieldName = 'VALORCOMNOTA'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoResumoQTDEFRETE: TFloatField
      Tag = 1
      DisplayLabel = 'Qtde Frete'
      FieldName = 'QTDEFRETE'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoResumoVALORFRETE: TFloatField
      Tag = 1
      DisplayLabel = 'Valor Frete'
      FieldName = 'VALORFRETE'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoResumoQTDEPESAGEM_COMPRA: TFloatField
      Tag = 1
      DisplayLabel = 'Qtde Compra'
      FieldName = 'QTDEPESAGEM_COMPRA'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoResumoVALORPESAGEM_COMPRA: TFloatField
      Tag = 1
      DisplayLabel = 'Valor Compra'
      FieldName = 'VALORPESAGEM_COMPRA'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoResumoQTDEDIFERENCA: TFloatField
      Tag = 1
      DisplayLabel = 'Qtde Diferen'#231'a'
      FieldName = 'QTDEDIFERENCA'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoResumoVALORDIFERENCA: TFloatField
      Tag = 1
      DisplayLabel = 'Valor Diferen'#231'a'
      FieldName = 'VALORDIFERENCA'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoResumoCODCXAGERENCIAL: TStringField
      Tag = 1
      DisplayLabel = 'Conta Caixa'
      FieldName = 'CODCXAGERENCIAL'
      FixedChar = True
      Size = 10
    end
    object qVisaoResumoCODCPG: TStringField
      Tag = 1
      DisplayLabel = 'Condi'#231#227'o Pagto'
      FieldName = 'CODCPG'
      FixedChar = True
      Size = 5
    end
    object qVisaoResumoCODCCUSTOGERENCIAL: TStringField
      Tag = 1
      DisplayLabel = 'Centro Custo'
      FieldName = 'CODCCUSTOGERENCIAL'
      FixedChar = True
      Size = 25
    end
  end
  object pprRelDemonstrativo: TppReport
    AutoStop = False
    DataPipeline = ppdbRelDemonstrativo
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 297000
    PrinterSetup.mmPaperWidth = 210000
    PrinterSetup.PaperSize = 9
    Units = utMillimeters
    AllowPrintToArchive = True
    AllowPrintToFile = True
    DeviceType = 'Screen'
    EmailSettings.ReportFormat = 'PDF'
    OutlineSettings.CreateNode = False
    OutlineSettings.CreatePageNodes = False
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PDFSettings.EmbedFontOptions = []
    PreviewFormSettings.WindowState = wsMaximized
    PreviewFormSettings.ZoomSetting = zs100Percent
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 458
    Top = 280
    Version = '11.06'
    mmColumnWidth = 0
    DataPipelineName = 'ppdbRelDemonstrativo'
    object ppHeaderBand3: TppHeaderBand
      BeforeGenerate = ppHeaderBand3BeforeGenerate
      mmBottomOffset = 0
      mmHeight = 48419
      mmPrintPosition = 0
      object ppShape18: TppShape
        UserName = 'Shape4'
        ParentWidth = True
        mmHeight = 16933
        mmLeft = 0
        mmTop = 0
        mmWidth = 197300
        BandType = 0
      end
      object ppLabel44: TppLabel
        UserName = 'Label1'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Demonstrativo de Fechamento'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 14
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 5821
        mmLeft = 2117
        mmTop = 5821
        mmWidth = 163513
        BandType = 0
      end
      object ppLabel45: TppLabel
        UserName = 'Label9'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Data - '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 170921
        mmTop = 1852
        mmWidth = 8731
        BandType = 0
      end
      object ppSystemVariable7: TppSystemVariable
        UserName = 'SystemVariable1'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 180182
        mmTop = 1852
        mmWidth = 14023
        BandType = 0
      end
      object ppLabel46: TppLabel
        UserName = 'Label10'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Hora - '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 170921
        mmTop = 6879
        mmWidth = 8996
        BandType = 0
      end
      object ppSystemVariable8: TppSystemVariable
        UserName = 'SystemVariable2'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        VarType = vtTime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 180182
        mmTop = 6879
        mmWidth = 11113
        BandType = 0
      end
      object ppLabel47: TppLabel
        UserName = 'Label14'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'P'#225'gina - '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 170657
        mmTop = 11642
        mmWidth = 11906
        BandType = 0
      end
      object ppSystemVariable9: TppSystemVariable
        UserName = 'SystemVariable3'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        VarType = vtPageNo
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 183092
        mmTop = 11642
        mmWidth = 1588
        BandType = 0
      end
      object ppShape19: TppShape
        UserName = 'Shape2'
        Brush.Style = bsClear
        mmHeight = 9790
        mmLeft = 0
        mmTop = 21167
        mmWidth = 47890
        BandType = 0
      end
      object ppLabel48: TppLabel
        UserName = 'Label19'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Per'#237'odo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        TextAlignment = taCentered
        mmHeight = 4233
        mmLeft = 1323
        mmTop = 18785
        mmWidth = 15610
        BandType = 0
      end
      object pplbPeriodoDemonstrativo: TppLabel
        UserName = 'Label201'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = '00/00/0000 '#224' 00/00/00000'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = []
        mmHeight = 3598
        mmLeft = 2381
        mmTop = 24606
        mmWidth = 43127
        BandType = 0
      end
      object ppLabel50: TppLabel
        UserName = 'Label31'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Produto'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3810
        mmLeft = 2646
        mmTop = 44186
        mmWidth = 12192
        BandType = 0
      end
      object ppLabel54: TppLabel
        UserName = 'Label35'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Ton. Total'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3810
        mmLeft = 73395
        mmTop = 44186
        mmWidth = 15240
        BandType = 0
      end
      object ppLabel55: TppLabel
        UserName = 'Label36'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Valor Total'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3810
        mmLeft = 125413
        mmTop = 44186
        mmWidth = 16468
        BandType = 0
      end
      object ppLabel56: TppLabel
        UserName = 'Label37'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Duplicata'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3810
        mmLeft = 152929
        mmTop = 44186
        mmWidth = 14351
        BandType = 0
      end
      object ppShape20: TppShape
        UserName = 'Shape20'
        Brush.Style = bsClear
        mmHeight = 9790
        mmLeft = 49742
        mmTop = 21167
        mmWidth = 122502
        BandType = 0
      end
      object ppLabel57: TppLabel
        UserName = 'Label57'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Cliente'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        TextAlignment = taCentered
        mmHeight = 4233
        mmLeft = 51065
        mmTop = 18785
        mmWidth = 13494
        BandType = 0
      end
      object ppLabel51: TppLabel
        UserName = 'Label51'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Vl. Unit'#225'rio'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3810
        mmLeft = 99219
        mmTop = 44186
        mmWidth = 16806
        BandType = 0
      end
      object ppLabel52: TppLabel
        UserName = 'Label52'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'L'#237'quido'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3810
        mmLeft = 173832
        mmTop = 44186
        mmWidth = 21960
        BandType = 0
      end
      object ppDBText29: TppDBText
        UserName = 'DBText29'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'NOME'
        DataPipeline = ppdbRelDemonstrativo
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppdbRelDemonstrativo'
        mmHeight = 3598
        mmLeft = 52652
        mmTop = 24606
        mmWidth = 117211
        BandType = 0
      end
      object ppLabel74: TppLabel
        UserName = 'Label601'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Venda'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 12
        Font.Style = [fsBold, fsItalic]
        Transparent = True
        mmHeight = 4953
        mmLeft = 2646
        mmTop = 36248
        mmWidth = 12742
        BandType = 0
      end
      object ppLine2: TppLine
        UserName = 'Line2'
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Weight = 0.750000000000000000
        mmHeight = 265
        mmLeft = 0
        mmTop = 47890
        mmWidth = 197380
        BandType = 0
      end
      object ppLine7: TppLine
        UserName = 'Line7'
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Weight = 0.750000000000000000
        mmHeight = 265
        mmLeft = 265
        mmTop = 47890
        mmWidth = 197380
        BandType = 0
      end
    end
    object ppDetailBand3: TppDetailBand
      BeforeGenerate = ppDetailBand3BeforeGenerate
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 4233
      mmPrintPosition = 0
      object ppDBText24: TppDBText
        UserName = 'DBText14'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'QTDEPESAGEM'
        DataPipeline = ppdbRelDemonstrativo
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppdbRelDemonstrativo'
        mmHeight = 3260
        mmLeft = 66675
        mmTop = 529
        mmWidth = 21960
        BandType = 4
      end
      object ppDBText25: TppDBText
        UserName = 'DBText15'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'VALORPESAGEM'
        DataPipeline = ppdbRelDemonstrativo
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppdbRelDemonstrativo'
        mmHeight = 3175
        mmLeft = 121179
        mmTop = 529
        mmWidth = 20638
        BandType = 4
      end
      object pplbUnitario: TppLabel
        UserName = 'lbUnitario'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = '0,00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3260
        mmLeft = 110681
        mmTop = 529
        mmWidth = 5503
        BandType = 4
      end
      object pplbLiquido: TppLabel
        UserName = 'lbUnitario1'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = '0,00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 3260
        mmLeft = 190289
        mmTop = 529
        mmWidth = 5503
        BandType = 4
      end
      object ppDBText26: TppDBText
        UserName = 'DBText26'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'VALORCOMNOTA'
        DataPipeline = ppdbRelDemonstrativo
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppdbRelDemonstrativo'
        mmHeight = 3260
        mmLeft = 143140
        mmTop = 529
        mmWidth = 24077
        BandType = 4
      end
      object ppDBText32: TppDBText
        UserName = 'DBText32'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'DESCRICAOCOMPLETA'
        DataPipeline = ppdbRelDemonstrativo
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        ParentDataPipeline = False
        Transparent = True
        DataPipelineName = 'ppdbRelDemonstrativo'
        mmHeight = 3175
        mmLeft = 2646
        mmTop = 529
        mmWidth = 63236
        BandType = 4
      end
    end
    object ppFooterBand1: TppFooterBand
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppSummaryBand3: TppSummaryBand
      PrintHeight = phDynamic
      AlignToBottom = False
      mmBottomOffset = 0
      mmHeight = 0
      mmPrintPosition = 0
    end
    object ppGroup2: TppGroup
      BreakName = 'CODCOLIGADA'
      DataPipeline = ppdbRelDemonstrativo
      OutlineSettings.CreateNode = True
      NewFile = False
      StartOnOddPage = False
      UserName = 'Group2'
      mmNewColumnThreshold = 0
      mmNewPageThreshold = 0
      DataPipelineName = 'ppdbRelDemonstrativo'
      object ppGroupHeaderBand2: TppGroupHeaderBand
        mmBottomOffset = 0
        mmHeight = 0
        mmPrintPosition = 0
      end
      object ppGroupFooterBand2: TppGroupFooterBand
        PrintHeight = phDynamic
        HideWhenOneDetail = False
        mmBottomOffset = 0
        mmHeight = 0
        mmPrintPosition = 0
      end
    end
    object ppGroup3: TppGroup
      BreakName = 'CODCFO'
      DataPipeline = ppdbRelDemonstrativo
      OutlineSettings.CreateNode = True
      NewPage = True
      NewFile = False
      StartOnOddPage = False
      UserName = 'Group3'
      mmNewColumnThreshold = 0
      mmNewPageThreshold = 0
      DataPipelineName = 'ppdbRelDemonstrativo'
      object ppGroupHeaderBand3: TppGroupHeaderBand
        mmBottomOffset = 0
        mmHeight = 0
        mmPrintPosition = 0
      end
      object ppGroupFooterBand3: TppGroupFooterBand
        BeforeGenerate = ppGroupFooterBand3BeforeGenerate
        PrintHeight = phDynamic
        HideWhenOneDetail = False
        mmBottomOffset = 0
        mmHeight = 24342
        mmPrintPosition = 0
        object ppDBCalc18: TppDBCalc
          UserName = 'DBCalc18'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'VALORPESAGEM'
          DataPipeline = ppdbRelDemonstrativo
          DisplayFormat = '###,###,##0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 9
          Font.Style = [fsBold]
          ParentDataPipeline = False
          ResetGroup = ppGroup3
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppdbRelDemonstrativo'
          mmHeight = 3704
          mmLeft = 121179
          mmTop = 0
          mmWidth = 20638
          BandType = 5
          GroupNo = 1
        end
        object ppDBCalc20: TppDBCalc
          UserName = 'DBCalc20'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'VALORCOMNOTA'
          DataPipeline = ppdbRelDemonstrativo
          DisplayFormat = '###,###,##0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 9
          Font.Style = [fsBold]
          ParentDataPipeline = False
          ResetGroup = ppGroup3
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppdbRelDemonstrativo'
          mmHeight = 3704
          mmLeft = 143140
          mmTop = 0
          mmWidth = 24077
          BandType = 5
          GroupNo = 1
        end
        object pplbValorLiquidoTotal: TppLabel
          UserName = 'lbValorLiquidoTotal'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          Caption = '0,00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 9
          Font.Style = [fsBold]
          TextAlignment = taRightJustified
          Transparent = True
          mmHeight = 3810
          mmLeft = 189569
          mmTop = 0
          mmWidth = 6223
          BandType = 5
          GroupNo = 1
        end
        object ppDBCalc23: TppDBCalc
          UserName = 'DBCalc23'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'QTDEPESAGEM'
          DataPipeline = ppdbRelDemonstrativo
          DisplayFormat = '###,###,##0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 9
          Font.Style = [fsBold]
          ParentDataPipeline = False
          ResetGroup = ppGroup3
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppdbRelDemonstrativo'
          mmHeight = 3704
          mmLeft = 67998
          mmTop = 0
          mmWidth = 20638
          BandType = 5
          GroupNo = 1
        end
        object ppSubReport1: TppSubReport
          UserName = 'SubReport1'
          ExpandAll = False
          NewPrintJob = False
          OutlineSettings.CreateNode = True
          TraverseAllData = False
          DataPipelineName = 'ppDBRelDemonstrativoCompra'
          mmHeight = 5027
          mmLeft = 0
          mmTop = 9525
          mmWidth = 197380
          BandType = 5
          GroupNo = 1
          mmBottomOffset = 0
          mmOverFlowOffset = 0
          mmStopPosition = 0
          object ppChildReport1: TppChildReport
            AutoStop = False
            DataPipeline = ppDBRelDemonstrativoCompra
            PrinterSetup.BinName = 'Default'
            PrinterSetup.DocumentName = 'Report'
            PrinterSetup.PaperName = 'A4'
            PrinterSetup.PrinterName = 'Default'
            PrinterSetup.SaveDeviceSettings = False
            PrinterSetup.mmMarginBottom = 6350
            PrinterSetup.mmMarginLeft = 6350
            PrinterSetup.mmMarginRight = 6350
            PrinterSetup.mmMarginTop = 6350
            PrinterSetup.mmPaperHeight = 297000
            PrinterSetup.mmPaperWidth = 210000
            PrinterSetup.PaperSize = 9
            Units = utMillimeters
            Version = '11.06'
            mmColumnWidth = 0
            DataPipelineName = 'ppDBRelDemonstrativoCompra'
            object ppTitleBand1: TppTitleBand
              mmBottomOffset = 0
              mmHeight = 17463
              mmPrintPosition = 0
              object ppLabel49: TppLabel
                UserName = 'Label49'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = 'Produto'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = [fsBold]
                Transparent = True
                mmHeight = 3810
                mmLeft = 2646
                mmTop = 13653
                mmWidth = 12192
                BandType = 1
              end
              object ppLabel58: TppLabel
                UserName = 'Label58'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = 'Ton. Total'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = [fsBold]
                TextAlignment = taRightJustified
                Transparent = True
                mmHeight = 3810
                mmLeft = 73395
                mmTop = 13653
                mmWidth = 15240
                BandType = 1
              end
              object ppLabel59: TppLabel
                UserName = 'Label59'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = 'Valor Total'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = [fsBold]
                TextAlignment = taRightJustified
                Transparent = True
                mmHeight = 3810
                mmLeft = 124291
                mmTop = 13653
                mmWidth = 16468
                BandType = 1
              end
              object ppLine4: TppLine
                UserName = 'Line4'
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Weight = 0.750000000000000000
                mmHeight = 265
                mmLeft = 0
                mmTop = 17198
                mmWidth = 141817
                BandType = 1
              end
              object ppLabel61: TppLabel
                UserName = 'Label61'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = 'Vl. Unit'#225'rio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = [fsBold]
                TextAlignment = taRightJustified
                Transparent = True
                mmHeight = 3810
                mmLeft = 97896
                mmTop = 13653
                mmWidth = 16806
                BandType = 1
              end
              object ppLabel60: TppLabel
                UserName = 'Label60'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = 'Compra'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 12
                Font.Style = [fsBold, fsItalic]
                Transparent = True
                mmHeight = 4953
                mmLeft = 2646
                mmTop = 5821
                mmWidth = 16002
                BandType = 1
              end
            end
            object ppDetailBand4: TppDetailBand
              BeforeGenerate = ppDetailBand4BeforeGenerate
              PrintHeight = phDynamic
              mmBottomOffset = 0
              mmHeight = 4233
              mmPrintPosition = 0
              object ppDBText21: TppDBText
                UserName = 'DBText21'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                DataField = 'QTDEPESAGEM_COMPRA'
                DataPipeline = ppDBRelDemonstrativoCompra
                DisplayFormat = '###,###,##0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                ParentDataPipeline = False
                TextAlignment = taRightJustified
                Transparent = True
                DataPipelineName = 'ppDBRelDemonstrativoCompra'
                mmHeight = 3260
                mmLeft = 66675
                mmTop = 529
                mmWidth = 21960
                BandType = 4
              end
              object ppDBText22: TppDBText
                UserName = 'DBText22'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                DataField = 'VALORPESAGEM_COMPRA'
                DataPipeline = ppDBRelDemonstrativoCompra
                DisplayFormat = '###,###,##0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                ParentDataPipeline = False
                TextAlignment = taRightJustified
                Transparent = True
                DataPipelineName = 'ppDBRelDemonstrativoCompra'
                mmHeight = 3260
                mmLeft = 115888
                mmTop = 529
                mmWidth = 24871
                BandType = 4
              end
              object ppDBText27: TppDBText
                UserName = 'DBText27'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                DataField = 'DESCRICAO'
                DataPipeline = ppDBRelDemonstrativoCompra
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                ParentDataPipeline = False
                Transparent = True
                DataPipelineName = 'ppDBRelDemonstrativoCompra'
                mmHeight = 3175
                mmLeft = 2646
                mmTop = 529
                mmWidth = 63236
                BandType = 4
              end
              object pplbUnitarioCompra: TppLabel
                UserName = 'lbUnitario2'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = 'lbUnitario'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                TextAlignment = taRightJustified
                Transparent = True
                mmHeight = 3260
                mmLeft = 102923
                mmTop = 529
                mmWidth = 11938
                BandType = 4
              end
            end
            object ppSummaryBand4: TppSummaryBand
              PrintHeight = phDynamic
              AlignToBottom = False
              mmBottomOffset = 0
              mmHeight = 11906
              mmPrintPosition = 0
              object ppDBCalc21: TppDBCalc
                UserName = 'DBCalc21'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                DataField = 'VALORPESAGEM_COMPRA'
                DataPipeline = ppDBRelDemonstrativoCompra
                DisplayFormat = '###,###,##0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = [fsBold]
                ParentDataPipeline = False
                ResetGroup = ppGroup2
                TextAlignment = taRightJustified
                Transparent = True
                DataPipelineName = 'ppDBRelDemonstrativoCompra'
                mmHeight = 3810
                mmLeft = 115888
                mmTop = 1323
                mmWidth = 24871
                BandType = 7
              end
              object ppDBCalc24: TppDBCalc
                UserName = 'DBCalc24'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                DataField = 'QTDEPESAGEM_COMPRA'
                DataPipeline = ppDBRelDemonstrativoCompra
                DisplayFormat = '###,###,##0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = [fsBold]
                ParentDataPipeline = False
                ResetGroup = ppGroup2
                TextAlignment = taRightJustified
                Transparent = True
                DataPipelineName = 'ppDBRelDemonstrativoCompra'
                mmHeight = 3810
                mmLeft = 63765
                mmTop = 1323
                mmWidth = 24871
                BandType = 7
              end
            end
          end
        end
        object ppSubReport2: TppSubReport
          UserName = 'SubReport2'
          ExpandAll = False
          NewPrintJob = False
          OutlineSettings.CreateNode = True
          ShiftRelativeTo = ppSubReport1
          TraverseAllData = False
          DataPipelineName = 'ppDBRelDemonstrativoFrete'
          mmHeight = 5027
          mmLeft = 0
          mmTop = 14288
          mmWidth = 197380
          BandType = 5
          GroupNo = 1
          mmBottomOffset = 0
          mmOverFlowOffset = 0
          mmStopPosition = 0
          object ppChildReport2: TppChildReport
            AutoStop = False
            DataPipeline = ppDBRelDemonstrativoFrete
            PrinterSetup.BinName = 'Default'
            PrinterSetup.DocumentName = 'Report'
            PrinterSetup.PaperName = 'A4'
            PrinterSetup.PrinterName = 'Default'
            PrinterSetup.SaveDeviceSettings = False
            PrinterSetup.mmMarginBottom = 6350
            PrinterSetup.mmMarginLeft = 6350
            PrinterSetup.mmMarginRight = 6350
            PrinterSetup.mmMarginTop = 6350
            PrinterSetup.mmPaperHeight = 297000
            PrinterSetup.mmPaperWidth = 210000
            PrinterSetup.PaperSize = 9
            Units = utMillimeters
            Version = '11.06'
            mmColumnWidth = 0
            DataPipelineName = 'ppDBRelDemonstrativoFrete'
            object ppTitleBand2: TppTitleBand
              mmBottomOffset = 0
              mmHeight = 18521
              mmPrintPosition = 0
              object ppLabel63: TppLabel
                UserName = 'Label49'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = 'Produto'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = [fsBold]
                Transparent = True
                mmHeight = 3810
                mmLeft = 2646
                mmTop = 14711
                mmWidth = 12192
                BandType = 1
              end
              object ppLabel65: TppLabel
                UserName = 'Label58'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = 'Ton. Total'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = [fsBold]
                TextAlignment = taRightJustified
                Transparent = True
                mmHeight = 3810
                mmLeft = 73395
                mmTop = 14711
                mmWidth = 15240
                BandType = 1
              end
              object ppLabel66: TppLabel
                UserName = 'Label59'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = 'Valor Total'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = [fsBold]
                TextAlignment = taRightJustified
                Transparent = True
                mmHeight = 3810
                mmLeft = 124291
                mmTop = 14817
                mmWidth = 16468
                BandType = 1
              end
              object ppLine5: TppLine
                UserName = 'Line4'
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Weight = 0.750000000000000000
                mmHeight = 265
                mmLeft = 0
                mmTop = 18256
                mmWidth = 141817
                BandType = 1
              end
              object ppLabel67: TppLabel
                UserName = 'Label61'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = 'Vl. Unit'#225'rio'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = [fsBold]
                TextAlignment = taRightJustified
                Transparent = True
                mmHeight = 3810
                mmLeft = 97896
                mmTop = 14711
                mmWidth = 16806
                BandType = 1
              end
              object ppLabel69: TppLabel
                UserName = 'Label60'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = 'Frete'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 12
                Font.Style = [fsBold, fsItalic]
                Transparent = True
                mmHeight = 4953
                mmLeft = 2646
                mmTop = 6879
                mmWidth = 10372
                BandType = 1
              end
            end
            object ppDetailBand5: TppDetailBand
              BeforeGenerate = ppDetailBand5BeforeGenerate
              mmBottomOffset = 0
              mmHeight = 4233
              mmPrintPosition = 0
              object ppDBText28: TppDBText
                UserName = 'DBText21'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                DataField = 'QTDEFRETE'
                DataPipeline = ppDBRelDemonstrativoFrete
                DisplayFormat = '###,###,##0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                ParentDataPipeline = False
                TextAlignment = taRightJustified
                Transparent = True
                DataPipelineName = 'ppDBRelDemonstrativoFrete'
                mmHeight = 3260
                mmLeft = 66675
                mmTop = 529
                mmWidth = 21960
                BandType = 4
              end
              object ppDBText30: TppDBText
                UserName = 'DBText22'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                DataField = 'VALORFRETE'
                DataPipeline = ppDBRelDemonstrativoFrete
                DisplayFormat = '###,###,##0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                ParentDataPipeline = False
                TextAlignment = taRightJustified
                Transparent = True
                DataPipelineName = 'ppDBRelDemonstrativoFrete'
                mmHeight = 3260
                mmLeft = 115888
                mmTop = 529
                mmWidth = 24871
                BandType = 4
              end
              object ppDBText31: TppDBText
                UserName = 'DBText27'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                DataField = 'DESCRICAO'
                DataPipeline = ppDBRelDemonstrativoFrete
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                ParentDataPipeline = False
                Transparent = True
                DataPipelineName = 'ppDBRelDemonstrativoFrete'
                mmHeight = 3175
                mmLeft = 2646
                mmTop = 529
                mmWidth = 63236
                BandType = 4
              end
              object pplbUnitarioFrete: TppLabel
                UserName = 'lbUnitario2'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = 'lbUnitario'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 8
                Font.Style = []
                TextAlignment = taRightJustified
                Transparent = True
                mmHeight = 3260
                mmLeft = 102923
                mmTop = 529
                mmWidth = 11938
                BandType = 4
              end
            end
            object ppSummaryBand5: TppSummaryBand
              PrintHeight = phDynamic
              AlignToBottom = False
              mmBottomOffset = 0
              mmHeight = 8202
              mmPrintPosition = 0
              object ppDBCalc22: TppDBCalc
                UserName = 'DBCalc22'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                DataField = 'VALORFRETE'
                DataPipeline = ppDBRelDemonstrativoFrete
                DisplayFormat = '###,###,##0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = [fsBold]
                ParentDataPipeline = False
                ResetGroup = ppGroup2
                TextAlignment = taRightJustified
                Transparent = True
                DataPipelineName = 'ppDBRelDemonstrativoFrete'
                mmHeight = 3810
                mmLeft = 115888
                mmTop = 1323
                mmWidth = 24871
                BandType = 7
              end
              object ppDBCalc25: TppDBCalc
                UserName = 'DBCalc25'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                DataField = 'QTDEFRETE'
                DataPipeline = ppDBRelDemonstrativoFrete
                DisplayFormat = '###,###,##0.00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = [fsBold]
                ParentDataPipeline = False
                ResetGroup = ppGroup2
                TextAlignment = taRightJustified
                Transparent = True
                DataPipelineName = 'ppDBRelDemonstrativoFrete'
                mmHeight = 3810
                mmLeft = 63765
                mmTop = 1323
                mmWidth = 24871
                BandType = 7
              end
            end
          end
        end
        object ppSubReport3: TppSubReport
          UserName = 'SubReport3'
          ExpandAll = False
          NewPrintJob = False
          OutlineSettings.CreateNode = True
          ShiftRelativeTo = ppSubReport2
          TraverseAllData = False
          DataPipelineName = 'ppdbRelDemonstrativo'
          mmHeight = 5027
          mmLeft = 0
          mmTop = 19050
          mmWidth = 197380
          BandType = 5
          GroupNo = 1
          mmBottomOffset = 0
          mmOverFlowOffset = 0
          mmStopPosition = 0
          object ppChildReport3: TppChildReport
            AutoStop = False
            DataPipeline = ppdbRelDemonstrativo
            PrinterSetup.BinName = 'Default'
            PrinterSetup.DocumentName = 'Report'
            PrinterSetup.PaperName = 'A4'
            PrinterSetup.PrinterName = 'Default'
            PrinterSetup.SaveDeviceSettings = False
            PrinterSetup.mmMarginBottom = 6350
            PrinterSetup.mmMarginLeft = 6350
            PrinterSetup.mmMarginRight = 6350
            PrinterSetup.mmMarginTop = 6350
            PrinterSetup.mmPaperHeight = 297000
            PrinterSetup.mmPaperWidth = 210000
            PrinterSetup.PaperSize = 9
            Units = utMillimeters
            Version = '11.06'
            mmColumnWidth = 0
            DataPipelineName = 'ppdbRelDemonstrativo'
            object ppDetailBand6: TppDetailBand
              mmBottomOffset = 0
              mmHeight = 0
              mmPrintPosition = 0
            end
            object ppSummaryBand6: TppSummaryBand
              BeforeGenerate = ppSummaryBand6BeforeGenerate
              AlignToBottom = False
              mmBottomOffset = 0
              mmHeight = 41275
              mmPrintPosition = 0
              object ppShape21: TppShape
                UserName = 'Shape21'
                Brush.Style = bsClear
                mmHeight = 31485
                mmLeft = 31750
                mmTop = 8467
                mmWidth = 66675
                BandType = 7
              end
              object ppLabel53: TppLabel
                UserName = 'Label53'
                HyperlinkColor = clBlue
                AutoSize = False
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = 'Resumo'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 10
                Font.Style = [fsBold]
                TextAlignment = taCentered
                mmHeight = 4233
                mmLeft = 33073
                mmTop = 6350
                mmWidth = 16669
                BandType = 7
              end
              object ppLabel70: TppLabel
                UserName = 'Label70'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = '(-) Compra'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 10
                Font.Style = [fsBold]
                TextAlignment = taCentered
                Transparent = True
                mmHeight = 4233
                mmLeft = 37042
                mmTop = 12965
                mmWidth = 17727
                BandType = 7
              end
              object ppLabel71: TppLabel
                UserName = 'Label71'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = '(+) Venda'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 10
                Font.Style = [fsBold]
                TextAlignment = taCentered
                Transparent = True
                mmHeight = 4233
                mmLeft = 37042
                mmTop = 19579
                mmWidth = 15875
                BandType = 7
              end
              object ppLabel72: TppLabel
                UserName = 'Label72'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = '(+) Frete'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 10
                Font.Style = [fsBold]
                TextAlignment = taCentered
                Transparent = True
                mmHeight = 4233
                mmLeft = 37042
                mmTop = 26194
                mmWidth = 14023
                BandType = 7
              end
              object ppLabel73: TppLabel
                UserName = 'Label73'
                HyperlinkColor = clBlue
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = 'Total'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 10
                Font.Style = [fsBold]
                TextAlignment = taCentered
                Transparent = True
                mmHeight = 4233
                mmLeft = 37042
                mmTop = 33338
                mmWidth = 8467
                BandType = 7
              end
              object ppLine6: TppLine
                UserName = 'Line6'
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Weight = 0.750000000000000000
                mmHeight = 265
                mmLeft = 37042
                mmTop = 32015
                mmWidth = 55563
                BandType = 7
              end
              object pplbTotalCompra: TppLabel
                UserName = 'lbTotalCompra'
                HyperlinkColor = clBlue
                AutoSize = False
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = '0,00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 10
                Font.Style = []
                TextAlignment = taRightJustified
                Transparent = True
                mmHeight = 3969
                mmLeft = 55298
                mmTop = 12965
                mmWidth = 35454
                BandType = 7
              end
              object pplbTotalVenda: TppLabel
                UserName = 'lbTotalVenda'
                HyperlinkColor = clBlue
                AutoSize = False
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = '0,00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 10
                Font.Style = []
                TextAlignment = taRightJustified
                Transparent = True
                mmHeight = 3969
                mmLeft = 55298
                mmTop = 19579
                mmWidth = 35454
                BandType = 7
              end
              object pplbTotalFrete: TppLabel
                UserName = 'lbTotalFrete'
                HyperlinkColor = clBlue
                AutoSize = False
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = '0,00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 10
                Font.Style = []
                TextAlignment = taRightJustified
                Transparent = True
                mmHeight = 3969
                mmLeft = 55298
                mmTop = 26194
                mmWidth = 35454
                BandType = 7
              end
              object pplbTotalGeral: TppLabel
                UserName = 'lbTotalGeral'
                HyperlinkColor = clBlue
                AutoSize = False
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = '0,00'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 10
                Font.Style = []
                TextAlignment = taRightJustified
                Transparent = True
                mmHeight = 3969
                mmLeft = 53446
                mmTop = 33338
                mmWidth = 37306
                BandType = 7
              end
              object ppShape23: TppShape
                UserName = 'Shape23'
                Brush.Style = bsClear
                mmHeight = 9790
                mmLeft = 0
                mmTop = 8467
                mmWidth = 28840
                BandType = 7
              end
              object ppLabel64: TppLabel
                UserName = 'Label64'
                HyperlinkColor = clBlue
                AutoSize = False
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = 'Vencimento'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 10
                Font.Style = [fsBold]
                TextAlignment = taCentered
                mmHeight = 4233
                mmLeft = 1323
                mmTop = 6615
                mmWidth = 23283
                BandType = 7
              end
              object pplbVencimento2: TppLabel
                UserName = 'lbVencimento1'
                HyperlinkColor = clBlue
                AutoSize = False
                Border.BorderPositions = []
                Border.Color = clBlack
                Border.Style = psSolid
                Border.Visible = False
                Caption = '00/00/0000'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Name = 'Arial'
                Font.Size = 9
                Font.Style = []
                TextAlignment = taCentered
                mmHeight = 3704
                mmLeft = 2381
                mmTop = 11906
                mmWidth = 24077
                BandType = 7
              end
            end
          end
        end
      end
    end
    object ppParameterList3: TppParameterList
    end
  end
  object qRelDemonstrativo: TQuery
    OnCalcFields = qRelDemonstrativoCalcFields
    DatabaseName = 'BD'
    SQL.Strings = (
      
        ' SELECT A.CODFILIAL,         A.CODCOLIGADA,         A.CODCFO,   ' +
        '      A.NOME,         A.CODIGOPRD,         A.IDPRD,         A.DE' +
        'SCRICAO,         A.CODCPG,         SUM(ISNULL(A.QTDEPESAGEM, 0))' +
        ' QTDEPESAGEM,         SUM(ISNULL(A.VALORPESAGEM, 0)) VALORPESAGE' +
        'M,         SUM(ISNULL(A.QTDECOMNOTA, 0)) QTDECOMNOTA,         SU' +
        'M(ISNULL(A.VALORCOMNOTA, 0)) VALORCOMNOTA,         SUM(ISNULL(A.' +
        'QTDEPESAGEM_COMPRA, 0)) QTDEPESAGEM_COMPRA,         SUM(ISNULL(A' +
        '.VALORPESAGEM_COMPRA, 0)) VALORPESAGEM_COMPRA,         SUM(ISNUL' +
        'L(A.QTDEFRETE, 0)) QTDEFRETE,         SUM(ISNULL(A.VALORFRETE, 0' +
        ')) VALORFRETE,         SUM(ISNULL(A.QTDEPESAGEM, 0)) - SUM(ISNUL' +
        'L(A.QTDECOMNOTA, 0)) QTDEDIFERENCA,         SUM(ISNULL(A.VALORPE' +
        'SAGEM, 0)) - SUM(ISNULL(A.VALORCOMNOTA, 0)) VALORDIFERENCA  FROM' +
        ' ( '
      
        ' SELECT A.CODFILIAL,         A.CODCOLIGADA,         E.CODCFO,   ' +
        '      E.NOME,         D.CODIGOPRD,         D.IDPRD,         D.DE' +
        'SCRICAO,         CAST(SUM(C.PESOLIQUIDOTOTAL / 1000) AS FLOAT) Q' +
        'TDEPESAGEM ,         CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * CASE' +
        ' ISNULL(ROUND(G.VROP2, 2), 0) WHEN 0 THEN ROUND(G.VROP1, 2) ELSE' +
        ' ROUND(G.VROP2, 2) END) AS FLOAT) as VALORPESAGEM,         NULL ' +
        'QTDECOMNOTA,         NULL VALORCOMNOTA,         NULL QTDEPESAGEM' +
        '_COMPRA,         NULL VALORPESAGEM_COMPRA,         NULL QTDEFRET' +
        'E,         NULL VALORFRETE,         (SELECT CODCPG FROM CRMINDEX' +
        ' WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG  FR' +
        'OM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, FCFO' +
        ' E, CRMINDEX F , CRMITMINDEX G, CRMCLIENTEDEPARAPRODUTO H  WHERE' +
        ' A.CODCOLIGADA = B.CODCOLIGADA    AND A.IDMOV = B.IDMOV    AND B' +
        '.CODCOLIGADA = C.CODCOLIGADA    AND B.IDPESAGEM = C.IDPESAGEM   ' +
        ' AND B.IDPRD = D.IDPRD    AND B.CODCOLIGADA = D.CODCOLIGADA    A' +
        'ND A.CODCFO = E.CODCFO    AND A.CODCOLCFO = E.CODCOLIGADA    AND' +
        ' A.CODCFO = F.CODCFO    AND A.CODCOLIGADA = F.CODCOLIGADA    AND' +
        ' F.CODCOLIGADA = G.CODCOLIGADA    AND F.IDINDEX = G.IDINDEX    A' +
        'ND G.CODCOLIGADA = C.CODCOLIGADA    AND E.CODCOLIGADA = H.CODCOL' +
        'CFO    AND E.CODCFO = H.CODCFO    AND CAST(G.IDPRD2 AS VARCHAR )' +
        ' + '#39'-'#39' + CAST(ROUND(B.VROP1, 2) AS VARCHAR) = B.IDPRD2    AND A.' +
        'IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHER' +
        'E CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL)    AN' +
        'D C.DATACRIACAO BETWEEN :DATAINICIAL AND :DATAFINAL    AND A.COD' +
        'COLIGADA = :CODCOLIGADA    AND C.STATUS <> '#39'2'#39'    AND A.TIPOMOVI' +
        'MENTO <> '#39'3'#39'    AND A.CODFILIAL = :CODFILIAL '
      '   AND E.CODCFO = :CODCFO '
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO , E.NOME, D.CODIG' +
        'OPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO '
      ' UNION '
      
        ' SELECT A.CODFILIAL,         A.CODCOLIGADA,         D.CODCFO,   ' +
        '      D.NOME,         (SELECT H.CODIGOPRD         FROM CRMCLIENT' +
        'EDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H         WHERE F.COD' +
        'COLIGADA=G.CODCOLIGADA AND               F.IDCLIENTEDEPARA=G.IDC' +
        'LIENTEDEPARA AND               G.CODCOLIGADA=H.CODCOLIGADA AND  ' +
        '             G.CODIGOPRDPARA=H.CODIGOPRD AND               F.COD' +
        'CFO=D.CODCFO AND               G.CODIGOPRDDE=C.CODIGOPRD) AS COD' +
        'IGOPRD,         (SELECT H.IDPRD         FROM CRMCLIENTEDEPARAPRO' +
        'DUTO F, CRMDEPARAPRODUTO G, TPRD H         WHERE F.CODCOLIGADA=G' +
        '.CODCOLIGADA AND               F.IDCLIENTEDEPARA=G.IDCLIENTEDEPA' +
        'RA AND               G.CODCOLIGADA=H.CODCOLIGADA AND            ' +
        '   G.CODIGOPRDPARA=H.CODIGOPRD AND               F.CODCFO=D.CODC' +
        'FO AND               G.CODIGOPRDDE=C.CODIGOPRD) AS IDPRD,       ' +
        '  (SELECT H.DESCRICAO         FROM CRMCLIENTEDEPARAPRODUTO F, CR' +
        'MDEPARAPRODUTO G, TPRD H         WHERE F.CODCOLIGADA=G.CODCOLIGA' +
        'DA AND               F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND    ' +
        '           G.CODCOLIGADA=H.CODCOLIGADA AND               G.CODIG' +
        'OPRDPARA=H.CODIGOPRD AND               F.CODCFO=D.CODCFO AND    ' +
        '           G.CODIGOPRDDE=C.CODIGOPRD) AS DESCRICAO,         NULL' +
        ' QTDEPESAGEM,         NULL VALORPESAGEM,         SUM(B.QUANTIDAD' +
        'E) QTDECOMNOTA,         SUM(B.VALORTOTALITEM) VALORCOMNOTA,     ' +
        '    NULL QTDEPESAGEM_COMPRA,         NULL VALORPESAGEM_COMPRA,  ' +
        '       NULL QTDEFRETE,         NULL VALORFRETE,         (SELECT ' +
        'CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = ' +
        'A.CODCFO) CODCPG  FROM TMOV A, TITMMOV B, TPRD C,  FCFO D, CRMRE' +
        'LAC E, CRMCLIENTEDEPARAPRODUTO F  WHERE A.CODCOLIGADA = B.CODCOL' +
        'IGADA    AND A.IDMOV = B.IDMOV    AND B.CODCOLIGADA = C.CODCOLIG' +
        'ADA    AND B.IDPRD = C.IDPRD    AND A.CODCOLCFO = D.CODCOLIGADA ' +
        '   AND A.CODCFO = D.CODCFO    AND A.CODFILIAL IN (1,5)    AND A.' +
        'CODCOLIGADA = E.CODCOLDESTINO    AND A.IDMOV = E.IDMOVDESTINO   ' +
        ' AND D.CODCOLIGADA = F.CODCOLCFO    AND D.CODCFO = F.CODCFO    A' +
        'ND A.CODCOLIGADA = :CODCOLIGADA    AND A.DATAEMISSAO BETWEEN :DA' +
        'TAINICIAL AND :DATAFINAL    AND A.IDMOV NOT IN (SELECT IDMOV FRO' +
        'M TMOVGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODF' +
        'ILIAL = A.CODFILIAL)    AND A.CODTMV IN ('#39'2.2.10'#39', '#39'2.2.12'#39', '#39'2.' +
        '2.20'#39','#39'2.2.21'#39', '#39'2.2.30'#39')    AND A.STATUS <> '#39'C'#39'    AND A.IDMOV ' +
        'NOT IN (SELECT IDMOVDESTINO FROM TMOVRELAC WHERE TIPORELAC = '#39'V'#39 +
        ')    AND A.CODFILIAL = :CODFILIAL '
      '   AND D.CODCFO = :CODCFO '
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, D.CODCFO, D.NOME, C.CODIGO' +
        'PRD, C.IDPRD, C.DESCRICAO, A.CODCFO, A.CODCOLCFO '
      ' UNION '
      
        ' SELECT A.CODFILIAL,         A.CODCOLIGADA,         E.CODCFO,   ' +
        '      E.NOME,         (SELECT H.CODIGOPRD           FROM CRMCLIE' +
        'NTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H           WHERE F' +
        '.CODCOLIGADA=G.CODCOLIGADA AND                 F.IDCLIENTEDEPARA' +
        '=G.IDCLIENTEDEPARA AND                 G.CODCOLIGADA=H.CODCOLIGA' +
        'DA AND                 G.CODIGOPRDPARA=H.CODIGOPRD AND          ' +
        '       F.CODCFO=E.CODCFO AND                 G.CODIGOPRDDE=D.COD' +
        'IGOPRD) AS CODIGOPRD,         (SELECT H.IDPRD           FROM CRM' +
        'CLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H           WHE' +
        'RE F.CODCOLIGADA=G.CODCOLIGADA AND                 F.IDCLIENTEDE' +
        'PARA=G.IDCLIENTEDEPARA AND                 G.CODCOLIGADA=H.CODCO' +
        'LIGADA AND                 G.CODIGOPRDPARA=H.CODIGOPRD AND      ' +
        '           F.CODCFO=E.CODCFO AND                 G.CODIGOPRDDE=D' +
        '.CODIGOPRD) AS IDPRD,         (SELECT H.DESCRICAO           FROM' +
        ' CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H          ' +
        ' WHERE F.CODCOLIGADA=G.CODCOLIGADA AND                 F.IDCLIEN' +
        'TEDEPARA=G.IDCLIENTEDEPARA AND                 G.CODCOLIGADA=H.C' +
        'ODCOLIGADA AND                 G.CODIGOPRDPARA=H.CODIGOPRD AND  ' +
        '               F.CODCFO=E.CODCFO AND                 G.CODIGOPRD' +
        'DE=D.CODIGOPRD) AS DESCRICAO,         CAST(SUM(C.PESOLIQUIDOTOTA' +
        'L / 1000) AS FLOAT) QTDEPESAGEM ,         CAST(SUM((C.PESOLIQUID' +
        'OTOTAL / 1000) * isnull(B.PRECOUNITARIO, 0)) AS FLOAT) as VALORP' +
        'ESAGEM,         NULL QTDECOMNOTA,         NULL VALORCOMNOTA,    ' +
        '     NULL QTDEPESAGEM_COMPRA,         NULL VALORPESAGEM_COMPRA, ' +
        '        NULL QTDEFRETE,         NULL VALORFRETE,         (SELECT' +
        ' CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO =' +
        ' A.CODCFO) CODCPG  FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPE' +
        'SAGEM C, TPRD D, FCFO E, CRMCLIENTEDEPARAPRODUTO F  WHERE A.CODC' +
        'OLIGADA = B.CODCOLIGADA    AND A.IDMOV = B.IDMOV    AND B.CODCOL' +
        'IGADA = C.CODCOLIGADA    AND B.IDPESAGEM = C.IDPESAGEM    AND B.' +
        'IDPRD = D.IDPRD    AND B.CODCOLIGADA = D.CODCOLIGADA    AND A.CO' +
        'DCFO = E.CODCFO    AND A.CODCOLCFO = E.CODCOLIGADA    AND A.CODC' +
        'OLIGADA = :CODCOLIGADA    AND E.CODCOLIGADA = F.CODCOLCFO    AND' +
        ' E.CODCFO = F.CODCFO    AND CAST(C.DATAHORACRIACAO AS DATE) BETW' +
        'EEN :DATAINICIAL AND :DATAFINAL    AND A.IDMOV NOT IN (SELECT ID' +
        'MOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCO' +
        'LIGADA AND CODFILIAL = A.CODFILIAL)    AND C.STATUS <> '#39'2'#39'    AN' +
        'D A.TIPOMOVIMENTO = '#39'2'#39'    AND A.CODFILIAL = :CODFILIAL '
      '   AND E.CODCFO = :CODCFO '
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGO' +
        'PRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO '
      ' UNION '
      
        '  SELECT A.CODFILIAL,          A.CODCOLIGADA,          E.CODCFO,' +
        '          E.NOME,          D.CODIGOPRD,          D.IDPRD,       ' +
        '   D.DESCRICAO,          NULL QTDEPESAGEM ,          NULL as VAL' +
        'ORPESAGEM,          NULL QTDECOMNOTA,          NULL VALORCOMNOTA' +
        ',          NULL QTDEPESAGEM_COMPRA,          NULL VALORPESAGEM_C' +
        'OMPRA,          CAST (SUM(C.PESOLIQUIDOTOTAL/1000)AS FLOAT) AS Q' +
        'TDEFRETE,          CAST (SUM(CASE WHEN I.IDTIPOVEICULO='#39'1'#39' THEN ' +
        '((C.PESOLIQUIDOTOTAL/1000)* ISNULL(G.VRFRETE,0)) ELSE           ' +
        '          CASE WHEN I.IDTIPOVEICULO='#39'3'#39' THEN ((C.PESOLIQUIDOTOTA' +
        'L/1000)* ISNULL(G.VRFRETE2,0)) ELSE 0 END END )AS FLOAT) AS VALO' +
        'RFRETE,          (SELECT CODCPG FROM CRMINDEX WHERE CODCOLCFO = ' +
        'A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG   FROM CRMMOVIMENTO A,' +
        ' CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D,         FCFO E, CRMIND' +
        'EX F , CRMITMINDEX G, CRMCLIENTEDEPARAPRODUTO H ,  CRMVEICULO I,' +
        ' CRMVEICULOTRANSPORTADORA J   WHERE  A.CODCOLIGADA = B.CODCOLIGA' +
        'DA          AND A.IDMOV = B.IDMOV          AND B.CODCOLIGADA = C' +
        '.CODCOLIGADA          AND B.IDPESAGEM = C.IDPESAGEM          AND' +
        ' B.IDPRD = D.IDPRD          AND B.CODCOLIGADA = D.CODCOLIGADA   ' +
        '       AND A.CODCFO = E.CODCFO          AND A.CODCOLCFO = E.CODC' +
        'OLIGADA          AND A.CODCFO = F.CODCFO          AND A.CODCOLIG' +
        'ADA = F.CODCOLIGADA          AND F.CODCOLIGADA = G.CODCOLIGADA  ' +
        '        AND F.IDINDEX = G.IDINDEX          AND G.CODCOLIGADA = C' +
        '.CODCOLIGADA          AND E.CODCOLIGADA = H.CODCOLCFO          A' +
        'ND E.CODCFO = H.CODCFO          AND C.CODCOLIGADA=I.CODCOLIGADA ' +
        '         AND C.IDVEICULO=I.IDVEICULO          AND I.CODCOLIGADA=' +
        'J.CODCOLIGADA          AND I.IDVEICULO=J.IDVEICULO          AND ' +
        'J.CODTRANSPORTADORA='#39'000032'#39'          AND CAST(G.IDPRD2 AS VARCH' +
        'AR ) + '#39'-'#39' + CAST(ROUND(B.VROP1, 2) AS VARCHAR) = B.IDPRD2      ' +
        '    AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALG' +
        'ERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFIL' +
        'IAL)          AND C.IDPESAGEM NOT IN (SELECT IDPESAGEM FROM CRMP' +
        'ESAGEMGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODF' +
        'ILIAL = A.CODFILIAL)          AND A.CODCOLIGADA = :CODCOLIGADA  ' +
        '        AND C.DATACRIACAO BETWEEN :DATAINICIAL AND :DATAFINAL   ' +
        '       AND A.CODFILIAL = :CODFILIAL          AND A.TIPOMOVIMENTO' +
        '<>'#39'3'#39'          AND C.STATUS <> '#39'2'#39' '
      '   AND E.CODCFO = :CODCFO '
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGO' +
        'PRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO '
      ' UNION '
      
        '  SELECT A.CODFILIAL,          A.CODCOLIGADA,          E.CODCFO,' +
        '          E.NOME,          (SELECT H.CODIGOPRD           FROM CR' +
        'MCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H           WH' +
        'ERE F.CODCOLIGADA=G.CODCOLIGADA AND                 F.IDCLIENTED' +
        'EPARA=G.IDCLIENTEDEPARA AND                 G.CODCOLIGADA=H.CODC' +
        'OLIGADA AND                 G.CODIGOPRDPARA=H.CODIGOPRD AND     ' +
        '            F.CODCFO=E.CODCFO AND                 G.CODIGOPRDDE=' +
        'D.CODIGOPRD) AS CODIGOPRD,          (SELECT H.IDPRD           FR' +
        'OM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H        ' +
        '   WHERE F.CODCOLIGADA=G.CODCOLIGADA AND                 F.IDCLI' +
        'ENTEDEPARA=G.IDCLIENTEDEPARA AND                 G.CODCOLIGADA=H' +
        '.CODCOLIGADA AND                 G.CODIGOPRDPARA=H.CODIGOPRD AND' +
        '                 F.CODCFO=E.CODCFO AND                 G.CODIGOP' +
        'RDDE=D.CODIGOPRD) AS IDPRD,           (SELECT H.DESCRICAO       ' +
        '     FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
        '           WHERE F.CODCOLIGADA=G.CODCOLIGADA AND                ' +
        '  F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND                  G.COD' +
        'COLIGADA=H.CODCOLIGADA AND                  G.CODIGOPRDPARA=H.CO' +
        'DIGOPRD AND                  F.CODCFO=E.CODCFO AND              ' +
        '    G.CODIGOPRDDE=D.CODIGOPRD) AS DESCRICAO,            NULL QTD' +
        'EPESAGEM ,            NULL VALORPESAGEM,            NULL QTDECOM' +
        'NOTA,             NULL VALORCOMNOTA ,            CAST(SUM(C.PESO' +
        'LIQUIDOTOTAL / 1000) AS FLOAT) QTDEPESAGEM_COMPRA ,            C' +
        'AST(SUM((C.PESOLIQUIDOTOTAL / 1000) * ISNULL(B.PRECOUNITARIO, 0)' +
        ') AS FLOAT) as VALORPESAGEM_COMPRA,         NULL QTDEFRETE,     ' +
        '    NULL VALORFRETE,         (SELECT CODCPG FROM CRMINDEX WHERE ' +
        'CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG  FROM CRMM' +
        'OVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C,       TPRD D, FCFO ' +
        'E, CRMCLIENTEDEPARAPRODUTO F  WHERE    A.CODCOLIGADA = B.CODCOLI' +
        'GADA       AND A.IDMOV = B.IDMOV       AND B.CODCOLIGADA = C.COD' +
        'COLIGADA       AND B.IDPESAGEM = C.IDPESAGEM       AND B.IDPRD =' +
        ' D.IDPRD       AND B.CODCOLIGADA = D.CODCOLIGADA       AND A.COD' +
        'CFO = E.CODCFO       AND A.CODCOLCFO = E.CODCOLIGADA       AND A' +
        '.CODCOLIGADA = :CODCOLIGADA       AND E.CODCOLIGADA = F.CODCOLCF' +
        'O       AND E.CODCFO = F.CODCFO       AND A.TIPOMOVIMENTO = '#39'3'#39' ' +
        '      AND CAST(C.DATAHORACRIACAO AS DATE) BETWEEN :DATAINICIAL A' +
        'ND :DATAFINAL       AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOV' +
        'IMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODF' +
        'ILIAL = A.CODFILIAL)       AND C.STATUS <> '#39'2'#39'       AND A.CODFI' +
        'LIAL = :CODFILIAL '
      '   AND E.CODCFO = :CODCFO '
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGO' +
        'PRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO '
      ' ) A WHERE 1 = 1 '
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, A.CODCFO, A.NOME, A.CODIGO' +
        'PRD, A.IDPRD, A.DESCRICAO, A.CODCPG  ORDER BY 1, 3')
    Left = 176
    Top = 280
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end>
    object qRelDemonstrativoCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
    end
    object qRelDemonstrativoCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
    end
    object qRelDemonstrativoCODCFO: TStringField
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qRelDemonstrativoNOME: TStringField
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qRelDemonstrativoCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qRelDemonstrativoIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object qRelDemonstrativoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      FixedChar = True
      Size = 240
    end
    object qRelDemonstrativoCODCPG: TStringField
      FieldName = 'CODCPG'
      FixedChar = True
      Size = 10
    end
    object qRelDemonstrativoQTDEPESAGEM: TFloatField
      FieldName = 'QTDEPESAGEM'
    end
    object qRelDemonstrativoVALORPESAGEM: TFloatField
      FieldName = 'VALORPESAGEM'
    end
    object qRelDemonstrativoQTDECOMNOTA: TFloatField
      FieldName = 'QTDECOMNOTA'
    end
    object qRelDemonstrativoVALORCOMNOTA: TFloatField
      FieldName = 'VALORCOMNOTA'
    end
    object qRelDemonstrativoQTDEPESAGEM_COMPRA: TFloatField
      FieldName = 'QTDEPESAGEM_COMPRA'
    end
    object qRelDemonstrativoVALORPESAGEM_COMPRA: TFloatField
      FieldName = 'VALORPESAGEM_COMPRA'
    end
    object qRelDemonstrativoQTDEFRETE: TFloatField
      FieldName = 'QTDEFRETE'
    end
    object qRelDemonstrativoVALORFRETE: TFloatField
      FieldName = 'VALORFRETE'
    end
    object qRelDemonstrativoQTDEDIFERENCA: TFloatField
      FieldName = 'QTDEDIFERENCA'
    end
    object qRelDemonstrativoVALORDIFERENCA: TFloatField
      FieldName = 'VALORDIFERENCA'
    end
    object qRelDemonstrativoDESCRICAOCOMPLETA: TStringField
      FieldKind = fkCalculated
      FieldName = 'DESCRICAOCOMPLETA'
      Size = 100
      Calculated = True
    end
    object qRelDemonstrativoOBSERVACAOPRODUTO: TStringField
      FieldName = 'OBSERVACAOPRODUTO'
      Size = 100
    end
  end
  object dsRelDemonstrativo: TDataSource
    DataSet = qRelDemonstrativo
    Left = 64
    Top = 282
  end
  object ppdbRelDemonstrativo: TppDBPipeline
    DataSource = dsRelDemonstrativo
    UserName = 'dbRelDemonstrativo'
    Left = 336
    Top = 280
    object ppdbRelDemonstrativoppField1: TppField
      FieldAlias = 'CODFILIAL'
      FieldName = 'CODFILIAL'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 0
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField2: TppField
      FieldAlias = 'CODCOLIGADA'
      FieldName = 'CODCOLIGADA'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 1
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField3: TppField
      FieldAlias = 'CODCFO'
      FieldName = 'CODCFO'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 2
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField4: TppField
      FieldAlias = 'NOME'
      FieldName = 'NOME'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 3
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField5: TppField
      FieldAlias = 'CODIGOPRD'
      FieldName = 'CODIGOPRD'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 4
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField6: TppField
      FieldAlias = 'IDPRD'
      FieldName = 'IDPRD'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 5
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField7: TppField
      FieldAlias = 'DESCRICAO'
      FieldName = 'DESCRICAO'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 6
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField8: TppField
      FieldAlias = 'CODCPG'
      FieldName = 'CODCPG'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 7
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField9: TppField
      FieldAlias = 'QTDEPESAGEM'
      FieldName = 'QTDEPESAGEM'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 8
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField10: TppField
      FieldAlias = 'VALORPESAGEM'
      FieldName = 'VALORPESAGEM'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 9
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField11: TppField
      FieldAlias = 'QTDECOMNOTA'
      FieldName = 'QTDECOMNOTA'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 10
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField12: TppField
      FieldAlias = 'VALORCOMNOTA'
      FieldName = 'VALORCOMNOTA'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 11
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField13: TppField
      FieldAlias = 'QTDEPESAGEM_COMPRA'
      FieldName = 'QTDEPESAGEM_COMPRA'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 12
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField14: TppField
      FieldAlias = 'VALORPESAGEM_COMPRA'
      FieldName = 'VALORPESAGEM_COMPRA'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 13
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField15: TppField
      FieldAlias = 'QTDEFRETE'
      FieldName = 'QTDEFRETE'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 14
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField16: TppField
      FieldAlias = 'VALORFRETE'
      FieldName = 'VALORFRETE'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 15
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField17: TppField
      FieldAlias = 'QTDEDIFERENCA'
      FieldName = 'QTDEDIFERENCA'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 16
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField18: TppField
      FieldAlias = 'VALORDIFERENCA'
      FieldName = 'VALORDIFERENCA'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 17
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField19: TppField
      FieldAlias = 'DESCRICAOCOMPLETA'
      FieldName = 'DESCRICAOCOMPLETA'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 18
      Searchable = False
      Sortable = False
    end
    object ppdbRelDemonstrativoppField20: TppField
      FieldAlias = 'OBSERVACAOPRODUTO'
      FieldName = 'OBSERVACAOPRODUTO'
      FieldLength = 0
      DataType = dtNotKnown
      DisplayWidth = 0
      Position = 19
      Searchable = False
      Sortable = False
    end
  end
  object dsRelDemonstrativoCompra: TDataSource
    DataSet = qRelDemonstrativoCompra
    Left = 64
    Top = 354
  end
  object qRelDemonstrativoCompra: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      ' SELECT A.CODFILIAL,         '
      '        A.CODCOLIGADA,         '
      '        A.CODCFO,         '
      '        A.NOME,         '
      '        A.CODIGOPRD,         '
      '        A.IDPRD,         '
      '        A.DESCRICAO,         '
      '        A.CODCPG,         '
      
        '       CAST( SUM(ISNULL(A.QTDEPESAGEM, 0)) AS NUMERIC(14,2)) QTD' +
        'EPESAGEM,         '
      
        '       CAST( SUM(ISNULL(A.VALORPESAGEM, 0)) AS NUMERIC(14,2)) VA' +
        'LORPESAGEM,         '
      
        '       CAST( SUM(ISNULL(A.QTDECOMNOTA, 0)) AS NUMERIC(14,2)) QTD' +
        'ECOMNOTA,         '
      
        '       CAST( SUM(ISNULL(A.VALORCOMNOTA, 0)) AS NUMERIC(14,2)) VA' +
        'LORCOMNOTA,         '
      
        '       CAST( SUM(ISNULL(A.QTDEPESAGEM_COMPRA, 0)) AS NUMERIC(14,' +
        '2)) QTDEPESAGEM_COMPRA,         '
      
        '       CAST( SUM(ISNULL(A.VALORPESAGEM_COMPRA, 0)) AS NUMERIC(14' +
        ',2)) VALORPESAGEM_COMPRA,         '
      
        '       CAST( SUM(ISNULL(A.QTDEFRETE, 0)) AS NUMERIC(14,2)) QTDEF' +
        'RETE,         '
      
        '       CAST( SUM(ISNULL(A.VALORFRETE, 0)) AS NUMERIC(14,2)) VALO' +
        'RFRETE,         '
      
        '       CAST( SUM(ISNULL(A.QTDEPESAGEM, 0)) - SUM(ISNULL(A.QTDECO' +
        'MNOTA, 0)) AS NUMERIC(14,2)) QTDEDIFERENCA,         '
      
        '       CAST( SUM(ISNULL(A.VALORPESAGEM, 0)) - SUM(ISNULL(A.VALOR' +
        'COMNOTA, 0)) AS NUMERIC(14,2)) VALORDIFERENCA  FROM ( '
      
        ' SELECT A.CODFILIAL,         A.CODCOLIGADA,         E.CODCFO,   ' +
        '      E.NOME,         D.CODIGOPRD,         D.IDPRD,         D.DE' +
        'SCRICAO,         CAST(SUM(C.PESOLIQUIDOTOTAL / 1000) AS FLOAT) Q' +
        'TDEPESAGEM ,         CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * CASE' +
        ' ISNULL(ROUND(G.VROP2, 2), 0) WHEN 0 THEN ROUND(G.VROP1, 2) ELSE' +
        ' ROUND(G.VROP2, 2) END) AS FLOAT) as VALORPESAGEM,         NULL ' +
        'QTDECOMNOTA,         NULL VALORCOMNOTA,         NULL QTDEPESAGEM' +
        '_COMPRA,         NULL VALORPESAGEM_COMPRA,         NULL QTDEFRET' +
        'E,         NULL VALORFRETE,         (SELECT CODCPG FROM CRMINDEX' +
        ' WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG  FR' +
        'OM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, FCFO' +
        ' E, CRMINDEX F , CRMITMINDEX G, CRMCLIENTEDEPARAPRODUTO H  WHERE' +
        ' A.CODCOLIGADA = B.CODCOLIGADA    AND A.IDMOV = B.IDMOV    AND B' +
        '.CODCOLIGADA = C.CODCOLIGADA    AND B.IDPESAGEM = C.IDPESAGEM   ' +
        ' AND B.IDPRD = D.IDPRD    AND B.CODCOLIGADA = D.CODCOLIGADA    A' +
        'ND A.CODCFO = E.CODCFO    AND A.CODCOLCFO = E.CODCOLIGADA    AND' +
        ' A.CODCFO = F.CODCFO    AND A.CODCOLIGADA = F.CODCOLIGADA    AND' +
        ' F.CODCOLIGADA = G.CODCOLIGADA    AND F.IDINDEX = G.IDINDEX    A' +
        'ND G.CODCOLIGADA = C.CODCOLIGADA    AND E.CODCOLIGADA = H.CODCOL' +
        'CFO    AND E.CODCFO = H.CODCFO    AND CAST(G.IDPRD2 AS VARCHAR )' +
        ' + '#39'-'#39' + CAST(ROUND(B.VROP1, 2) AS VARCHAR) = B.IDPRD2    AND A.' +
        'IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHER' +
        'E CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL)    AN' +
        'D C.DATACRIACAO BETWEEN :DATAINICIAL AND :DATAFINAL    AND A.COD' +
        'COLIGADA = :CODCOLIGADA    AND C.STATUS <> '#39'2'#39'    AND A.TIPOMOVI' +
        'MENTO <> '#39'3'#39'    AND A.CODFILIAL = :CODFILIAL '
      ''
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO , E.NOME, D.CODIG' +
        'OPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO '
      ' UNION '
      
        ' SELECT A.CODFILIAL,         A.CODCOLIGADA,         D.CODCFO,   ' +
        '      D.NOME,         (SELECT H.CODIGOPRD         FROM CRMCLIENT' +
        'EDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H         WHERE F.COD' +
        'COLIGADA=G.CODCOLIGADA AND               F.IDCLIENTEDEPARA=G.IDC' +
        'LIENTEDEPARA AND               G.CODCOLIGADA=H.CODCOLIGADA AND  ' +
        '             G.CODIGOPRDPARA=H.CODIGOPRD AND               F.COD' +
        'CFO=D.CODCFO AND               G.CODIGOPRDDE=C.CODIGOPRD) AS COD' +
        'IGOPRD,         (SELECT H.IDPRD         FROM CRMCLIENTEDEPARAPRO' +
        'DUTO F, CRMDEPARAPRODUTO G, TPRD H         WHERE F.CODCOLIGADA=G' +
        '.CODCOLIGADA AND               F.IDCLIENTEDEPARA=G.IDCLIENTEDEPA' +
        'RA AND               G.CODCOLIGADA=H.CODCOLIGADA AND            ' +
        '   G.CODIGOPRDPARA=H.CODIGOPRD AND               F.CODCFO=D.CODC' +
        'FO AND               G.CODIGOPRDDE=C.CODIGOPRD) AS IDPRD,       ' +
        '  (SELECT H.DESCRICAO         FROM CRMCLIENTEDEPARAPRODUTO F, CR' +
        'MDEPARAPRODUTO G, TPRD H         WHERE F.CODCOLIGADA=G.CODCOLIGA' +
        'DA AND               F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND    ' +
        '           G.CODCOLIGADA=H.CODCOLIGADA AND               G.CODIG' +
        'OPRDPARA=H.CODIGOPRD AND               F.CODCFO=D.CODCFO AND    ' +
        '           G.CODIGOPRDDE=C.CODIGOPRD) AS DESCRICAO,         NULL' +
        ' QTDEPESAGEM,         NULL VALORPESAGEM,         SUM(B.QUANTIDAD' +
        'E) QTDECOMNOTA,         SUM(B.VALORTOTALITEM) VALORCOMNOTA,     ' +
        '    NULL QTDEPESAGEM_COMPRA,         NULL VALORPESAGEM_COMPRA,  ' +
        '       NULL QTDEFRETE,         NULL VALORFRETE,         (SELECT ' +
        'CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = ' +
        'A.CODCFO) CODCPG  FROM TMOV A, TITMMOV B, TPRD C,  FCFO D, CRMRE' +
        'LAC E, CRMCLIENTEDEPARAPRODUTO F  WHERE A.CODCOLIGADA = B.CODCOL' +
        'IGADA    AND A.IDMOV = B.IDMOV    AND B.CODCOLIGADA = C.CODCOLIG' +
        'ADA    AND B.IDPRD = C.IDPRD    AND A.CODCOLCFO = D.CODCOLIGADA ' +
        '   AND A.CODCFO = D.CODCFO    AND A.CODFILIAL IN (1,5)    AND A.' +
        'CODCOLIGADA = E.CODCOLDESTINO    AND A.IDMOV = E.IDMOVDESTINO   ' +
        ' AND D.CODCOLIGADA = F.CODCOLCFO    AND D.CODCFO = F.CODCFO    A' +
        'ND A.CODCOLIGADA = :CODCOLIGADA    AND A.DATAEMISSAO BETWEEN :DA' +
        'TAINICIAL AND :DATAFINAL    AND A.IDMOV NOT IN (SELECT IDMOV FRO' +
        'M TMOVGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODF' +
        'ILIAL = A.CODFILIAL)    AND A.CODTMV IN ('#39'2.2.10'#39', '#39'2.2.12'#39', '#39'2.' +
        '2.20'#39','#39'2.2.21'#39', '#39'2.2.30'#39')    AND A.STATUS <> '#39'C'#39'    AND A.IDMOV ' +
        'NOT IN (SELECT IDMOVDESTINO FROM TMOVRELAC WHERE TIPORELAC = '#39'V'#39 +
        ')    AND A.CODFILIAL = :CODFILIAL '
      ''
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, D.CODCFO, D.NOME, C.CODIGO' +
        'PRD, C.IDPRD, C.DESCRICAO, A.CODCFO, A.CODCOLCFO '
      ' UNION '
      
        ' SELECT A.CODFILIAL,         A.CODCOLIGADA,         E.CODCFO,   ' +
        '      E.NOME,         (SELECT H.CODIGOPRD           FROM CRMCLIE' +
        'NTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H           WHERE F' +
        '.CODCOLIGADA=G.CODCOLIGADA AND                 F.IDCLIENTEDEPARA' +
        '=G.IDCLIENTEDEPARA AND                 G.CODCOLIGADA=H.CODCOLIGA' +
        'DA AND                 G.CODIGOPRDPARA=H.CODIGOPRD AND          ' +
        '       F.CODCFO=E.CODCFO AND                 G.CODIGOPRDDE=D.COD' +
        'IGOPRD) AS CODIGOPRD,         (SELECT H.IDPRD           FROM CRM' +
        'CLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H           WHE' +
        'RE F.CODCOLIGADA=G.CODCOLIGADA AND                 F.IDCLIENTEDE' +
        'PARA=G.IDCLIENTEDEPARA AND                 G.CODCOLIGADA=H.CODCO' +
        'LIGADA AND                 G.CODIGOPRDPARA=H.CODIGOPRD AND      ' +
        '           F.CODCFO=E.CODCFO AND                 G.CODIGOPRDDE=D' +
        '.CODIGOPRD) AS IDPRD,         (SELECT H.DESCRICAO           FROM' +
        ' CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H          ' +
        ' WHERE F.CODCOLIGADA=G.CODCOLIGADA AND                 F.IDCLIEN' +
        'TEDEPARA=G.IDCLIENTEDEPARA AND                 G.CODCOLIGADA=H.C' +
        'ODCOLIGADA AND                 G.CODIGOPRDPARA=H.CODIGOPRD AND  ' +
        '               F.CODCFO=E.CODCFO AND                 G.CODIGOPRD' +
        'DE=D.CODIGOPRD) AS DESCRICAO,         CAST(SUM(C.PESOLIQUIDOTOTA' +
        'L / 1000) AS FLOAT) QTDEPESAGEM ,         CAST(SUM((C.PESOLIQUID' +
        'OTOTAL / 1000) * isnull(B.PRECOUNITARIO, 0)) AS FLOAT) as VALORP' +
        'ESAGEM,         NULL QTDECOMNOTA,         NULL VALORCOMNOTA,    ' +
        '     NULL QTDEPESAGEM_COMPRA,         NULL VALORPESAGEM_COMPRA, ' +
        '        NULL QTDEFRETE,         NULL VALORFRETE,         (SELECT' +
        ' CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO =' +
        ' A.CODCFO) CODCPG  FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPE' +
        'SAGEM C, TPRD D, FCFO E, CRMCLIENTEDEPARAPRODUTO F  WHERE A.CODC' +
        'OLIGADA = B.CODCOLIGADA    AND A.IDMOV = B.IDMOV    AND B.CODCOL' +
        'IGADA = C.CODCOLIGADA    AND B.IDPESAGEM = C.IDPESAGEM    AND B.' +
        'IDPRD = D.IDPRD    AND B.CODCOLIGADA = D.CODCOLIGADA    AND A.CO' +
        'DCFO = E.CODCFO    AND A.CODCOLCFO = E.CODCOLIGADA    AND A.CODC' +
        'OLIGADA = :CODCOLIGADA    AND E.CODCOLIGADA = F.CODCOLCFO    AND' +
        ' E.CODCFO = F.CODCFO    AND CAST(C.DATAHORACRIACAO AS DATE) BETW' +
        'EEN :DATAINICIAL AND :DATAFINAL    AND A.IDMOV NOT IN (SELECT ID' +
        'MOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCO' +
        'LIGADA AND CODFILIAL = A.CODFILIAL)    AND C.STATUS <> '#39'2'#39'    AN' +
        'D A.TIPOMOVIMENTO = '#39'2'#39'    AND A.CODFILIAL = :CODFILIAL '
      ''
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGO' +
        'PRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO '
      ' UNION '
      
        '  SELECT A.CODFILIAL,          A.CODCOLIGADA,          E.CODCFO,' +
        '          E.NOME,          D.CODIGOPRD,          D.IDPRD,       ' +
        '   D.DESCRICAO,          NULL QTDEPESAGEM ,          NULL as VAL' +
        'ORPESAGEM,          NULL QTDECOMNOTA,          NULL VALORCOMNOTA' +
        ',          NULL QTDEPESAGEM_COMPRA,          NULL VALORPESAGEM_C' +
        'OMPRA,          CAST (SUM(C.PESOLIQUIDOTOTAL/1000)AS FLOAT) AS Q' +
        'TDEFRETE,          CAST (SUM(CASE WHEN I.IDTIPOVEICULO='#39'1'#39' THEN ' +
        '((C.PESOLIQUIDOTOTAL/1000)* ISNULL(G.VRFRETE,0)) ELSE           ' +
        '          CASE WHEN I.IDTIPOVEICULO='#39'3'#39' THEN ((C.PESOLIQUIDOTOTA' +
        'L/1000)* ISNULL(G.VRFRETE2,0)) ELSE 0 END END )AS FLOAT) AS VALO' +
        'RFRETE,          (SELECT CODCPG FROM CRMINDEX WHERE CODCOLCFO = ' +
        'A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG   FROM CRMMOVIMENTO A,' +
        ' CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D,         FCFO E, CRMIND' +
        'EX F , CRMITMINDEX G, CRMCLIENTEDEPARAPRODUTO H ,  CRMVEICULO I,' +
        ' CRMVEICULOTRANSPORTADORA J   WHERE  A.CODCOLIGADA = B.CODCOLIGA' +
        'DA          AND A.IDMOV = B.IDMOV          AND B.CODCOLIGADA = C' +
        '.CODCOLIGADA          AND B.IDPESAGEM = C.IDPESAGEM          AND' +
        ' B.IDPRD = D.IDPRD          AND B.CODCOLIGADA = D.CODCOLIGADA   ' +
        '       AND A.CODCFO = E.CODCFO          AND A.CODCOLCFO = E.CODC' +
        'OLIGADA          AND A.CODCFO = F.CODCFO          AND A.CODCOLIG' +
        'ADA = F.CODCOLIGADA          AND F.CODCOLIGADA = G.CODCOLIGADA  ' +
        '        AND F.IDINDEX = G.IDINDEX          AND G.CODCOLIGADA = C' +
        '.CODCOLIGADA          AND E.CODCOLIGADA = H.CODCOLCFO          A' +
        'ND E.CODCFO = H.CODCFO          AND C.CODCOLIGADA=I.CODCOLIGADA ' +
        '         AND C.IDVEICULO=I.IDVEICULO          AND I.CODCOLIGADA=' +
        'J.CODCOLIGADA          AND I.IDVEICULO=J.IDVEICULO          AND ' +
        'J.CODTRANSPORTADORA='#39'000032'#39'          AND CAST(G.IDPRD2 AS VARCH' +
        'AR ) + '#39'-'#39' + CAST(ROUND(B.VROP1, 2) AS VARCHAR) = B.IDPRD2      ' +
        '    AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALG' +
        'ERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFIL' +
        'IAL)          AND C.IDPESAGEM NOT IN (SELECT IDPESAGEM FROM CRMP' +
        'ESAGEMGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODF' +
        'ILIAL = A.CODFILIAL)          AND A.CODCOLIGADA = :CODCOLIGADA  ' +
        '        AND C.DATACRIACAO BETWEEN :DATAINICIAL AND :DATAFINAL   ' +
        '       AND A.CODFILIAL = :CODFILIAL          AND A.TIPOMOVIMENTO' +
        '<>'#39'3'#39'          AND C.STATUS <> '#39'2'#39' '
      ''
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGO' +
        'PRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO '
      ' UNION '
      
        '  SELECT A.CODFILIAL,          A.CODCOLIGADA,          E.CODCFO,' +
        '          E.NOME,          (SELECT H.CODIGOPRD           FROM CR' +
        'MCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H           WH' +
        'ERE F.CODCOLIGADA=G.CODCOLIGADA AND                 F.IDCLIENTED' +
        'EPARA=G.IDCLIENTEDEPARA AND                 G.CODCOLIGADA=H.CODC' +
        'OLIGADA AND                 G.CODIGOPRDPARA=H.CODIGOPRD AND     ' +
        '            F.CODCFO=E.CODCFO AND                 G.CODIGOPRDDE=' +
        'D.CODIGOPRD) AS CODIGOPRD,          (SELECT H.IDPRD           FR' +
        'OM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H        ' +
        '   WHERE F.CODCOLIGADA=G.CODCOLIGADA AND                 F.IDCLI' +
        'ENTEDEPARA=G.IDCLIENTEDEPARA AND                 G.CODCOLIGADA=H' +
        '.CODCOLIGADA AND                 G.CODIGOPRDPARA=H.CODIGOPRD AND' +
        '                 F.CODCFO=E.CODCFO AND                 G.CODIGOP' +
        'RDDE=D.CODIGOPRD) AS IDPRD,           (SELECT H.DESCRICAO       ' +
        '     FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
        '           WHERE F.CODCOLIGADA=G.CODCOLIGADA AND                ' +
        '  F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND                  G.COD' +
        'COLIGADA=H.CODCOLIGADA AND                  G.CODIGOPRDPARA=H.CO' +
        'DIGOPRD AND                  F.CODCFO=E.CODCFO AND              ' +
        '    G.CODIGOPRDDE=D.CODIGOPRD) AS DESCRICAO,            NULL QTD' +
        'EPESAGEM ,            NULL VALORPESAGEM,            NULL QTDECOM' +
        'NOTA,             NULL VALORCOMNOTA ,            CAST(SUM(C.PESO' +
        'LIQUIDOTOTAL / 1000) AS FLOAT) QTDEPESAGEM_COMPRA ,            C' +
        'AST(SUM((C.PESOLIQUIDOTOTAL / 1000) * ISNULL(B.PRECOUNITARIO, 0)' +
        ') AS FLOAT) as VALORPESAGEM_COMPRA,         NULL QTDEFRETE,     ' +
        '    NULL VALORFRETE,         (SELECT CODCPG FROM CRMINDEX WHERE ' +
        'CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG  FROM CRMM' +
        'OVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C,       TPRD D, FCFO ' +
        'E, CRMCLIENTEDEPARAPRODUTO F  WHERE    A.CODCOLIGADA = B.CODCOLI' +
        'GADA       AND A.IDMOV = B.IDMOV       AND B.CODCOLIGADA = C.COD' +
        'COLIGADA       AND B.IDPESAGEM = C.IDPESAGEM       AND B.IDPRD =' +
        ' D.IDPRD       AND B.CODCOLIGADA = D.CODCOLIGADA       AND A.COD' +
        'CFO = E.CODCFO       AND A.CODCOLCFO = E.CODCOLIGADA       AND A' +
        '.CODCOLIGADA = :CODCOLIGADA       AND E.CODCOLIGADA = F.CODCOLCF' +
        'O       AND E.CODCFO = F.CODCFO       AND A.TIPOMOVIMENTO = '#39'3'#39' ' +
        '      AND CAST(C.DATAHORACRIACAO AS DATE) BETWEEN :DATAINICIAL A' +
        'ND :DATAFINAL       AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOV' +
        'IMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODF' +
        'ILIAL = A.CODFILIAL)       AND C.STATUS <> '#39'2'#39'       AND A.CODFI' +
        'LIAL = :CODFILIAL '
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGO' +
        'PRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO '
      ' ) A WHERE 1 = 1 '
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, A.CODCFO, A.NOME, A.CODIGO' +
        'PRD, A.IDPRD, A.DESCRICAO, A.CODCPG  ORDER BY 1, 3'
      ''
      '')
    Left = 192
    Top = 354
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptInput
      end>
    object qRelDemonstrativoCompraCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
    end
    object qRelDemonstrativoCompraCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
    end
    object qRelDemonstrativoCompraCODCFO: TStringField
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qRelDemonstrativoCompraNOME: TStringField
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qRelDemonstrativoCompraCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qRelDemonstrativoCompraIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object qRelDemonstrativoCompraDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      FixedChar = True
      Size = 240
    end
    object qRelDemonstrativoCompraCODCPG: TStringField
      FieldName = 'CODCPG'
      FixedChar = True
      Size = 10
    end
    object qRelDemonstrativoCompraQTDEPESAGEM: TFloatField
      FieldName = 'QTDEPESAGEM'
    end
    object qRelDemonstrativoCompraVALORPESAGEM: TFloatField
      FieldName = 'VALORPESAGEM'
    end
    object qRelDemonstrativoCompraQTDECOMNOTA: TFloatField
      FieldName = 'QTDECOMNOTA'
    end
    object qRelDemonstrativoCompraVALORCOMNOTA: TFloatField
      FieldName = 'VALORCOMNOTA'
    end
    object qRelDemonstrativoCompraQTDEPESAGEM_COMPRA: TFloatField
      FieldName = 'QTDEPESAGEM_COMPRA'
    end
    object qRelDemonstrativoCompraVALORPESAGEM_COMPRA: TFloatField
      FieldName = 'VALORPESAGEM_COMPRA'
    end
    object qRelDemonstrativoCompraQTDEFRETE: TFloatField
      FieldName = 'QTDEFRETE'
    end
    object qRelDemonstrativoCompraVALORFRETE: TFloatField
      FieldName = 'VALORFRETE'
    end
    object qRelDemonstrativoCompraQTDEDIFERENCA: TFloatField
      FieldName = 'QTDEDIFERENCA'
    end
    object qRelDemonstrativoCompraVALORDIFERENCA: TFloatField
      FieldName = 'VALORDIFERENCA'
    end
  end
  object dsRelDemonstrativoFrete: TDataSource
    DataSet = qRelDemonstrativoFrete
    Left = 64
    Top = 426
  end
  object qRelDemonstrativoFrete: TQuery
    DatabaseName = 'BD'
    SQL.Strings = (
      ' SELECT A.CODFILIAL,         '
      '        A.CODCOLIGADA,         '
      '        A.CODCFO,         '
      '        A.NOME,         '
      '        A.CODIGOPRD,         '
      '        A.IDPRD,         '
      '        A.DESCRICAO,         '
      '        A.CODCPG,         '
      
        '       CAST( SUM(ISNULL(A.QTDEPESAGEM, 0)) AS NUMERIC(14,2)) QTD' +
        'EPESAGEM,         '
      
        '       CAST( SUM(ISNULL(A.VALORPESAGEM, 0)) AS NUMERIC(14,2)) VA' +
        'LORPESAGEM,         '
      
        '       CAST( SUM(ISNULL(A.QTDECOMNOTA, 0)) AS NUMERIC(14,2)) QTD' +
        'ECOMNOTA,         '
      
        '       CAST( SUM(ISNULL(A.VALORCOMNOTA, 0)) AS NUMERIC(14,2)) VA' +
        'LORCOMNOTA,         '
      
        '       CAST( SUM(ISNULL(A.QTDEPESAGEM_COMPRA, 0)) AS NUMERIC(14,' +
        '2)) QTDEPESAGEM_COMPRA,         '
      
        '       CAST( SUM(ISNULL(A.VALORPESAGEM_COMPRA, 0)) AS NUMERIC(14' +
        ',2)) VALORPESAGEM_COMPRA,         '
      
        '       CAST( SUM(ISNULL(A.QTDEFRETE, 0)) AS NUMERIC(14,2)) QTDEF' +
        'RETE,         '
      
        '       CAST( SUM(ISNULL(A.VALORFRETE, 0)) AS NUMERIC(14,2)) VALO' +
        'RFRETE,         '
      
        '       CAST( SUM(ISNULL(A.QTDEPESAGEM, 0)) - SUM(ISNULL(A.QTDECO' +
        'MNOTA, 0)) AS NUMERIC(14,2)) QTDEDIFERENCA,         '
      
        '       CAST( SUM(ISNULL(A.VALORPESAGEM, 0)) - SUM(ISNULL(A.VALOR' +
        'COMNOTA, 0)) AS NUMERIC(14,2)) VALORDIFERENCA  FROM ( '
      
        ' SELECT A.CODFILIAL,         A.CODCOLIGADA,         E.CODCFO,   ' +
        '      E.NOME,         D.CODIGOPRD,         D.IDPRD,         D.DE' +
        'SCRICAO,         CAST(SUM(C.PESOLIQUIDOTOTAL / 1000) AS FLOAT) Q' +
        'TDEPESAGEM ,         CAST(SUM((C.PESOLIQUIDOTOTAL / 1000) * CASE' +
        ' ISNULL(ROUND(G.VROP2, 2), 0) WHEN 0 THEN ROUND(G.VROP1, 2) ELSE' +
        ' ROUND(G.VROP2, 2) END) AS FLOAT) as VALORPESAGEM,         NULL ' +
        'QTDECOMNOTA,         NULL VALORCOMNOTA,         NULL QTDEPESAGEM' +
        '_COMPRA,         NULL VALORPESAGEM_COMPRA,         NULL QTDEFRET' +
        'E,         NULL VALORFRETE,         (SELECT CODCPG FROM CRMINDEX' +
        ' WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG  FR' +
        'OM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D, FCFO' +
        ' E, CRMINDEX F , CRMITMINDEX G, CRMCLIENTEDEPARAPRODUTO H  WHERE' +
        ' A.CODCOLIGADA = B.CODCOLIGADA    AND A.IDMOV = B.IDMOV    AND B' +
        '.CODCOLIGADA = C.CODCOLIGADA    AND B.IDPESAGEM = C.IDPESAGEM   ' +
        ' AND B.IDPRD = D.IDPRD    AND B.CODCOLIGADA = D.CODCOLIGADA    A' +
        'ND A.CODCFO = E.CODCFO    AND A.CODCOLCFO = E.CODCOLIGADA    AND' +
        ' A.CODCFO = F.CODCFO    AND A.CODCOLIGADA = F.CODCOLIGADA    AND' +
        ' F.CODCOLIGADA = G.CODCOLIGADA    AND F.IDINDEX = G.IDINDEX    A' +
        'ND G.CODCOLIGADA = C.CODCOLIGADA    AND E.CODCOLIGADA = H.CODCOL' +
        'CFO    AND E.CODCFO = H.CODCFO    AND CAST(G.IDPRD2 AS VARCHAR )' +
        ' + '#39'-'#39' + CAST(ROUND(B.VROP1, 2) AS VARCHAR) = B.IDPRD2    AND A.' +
        'IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALGERADO WHER' +
        'E CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFILIAL)    AN' +
        'D C.DATACRIACAO BETWEEN :DATAINICIAL AND :DATAFINAL    AND A.COD' +
        'COLIGADA = :CODCOLIGADA    AND C.STATUS <> '#39'2'#39'    AND A.TIPOMOVI' +
        'MENTO <> '#39'3'#39'    AND A.CODFILIAL = :CODFILIAL '
      ''
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO , E.NOME, D.CODIG' +
        'OPRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO '
      ' UNION '
      
        ' SELECT A.CODFILIAL,         A.CODCOLIGADA,         D.CODCFO,   ' +
        '      D.NOME,         (SELECT H.CODIGOPRD         FROM CRMCLIENT' +
        'EDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H         WHERE F.COD' +
        'COLIGADA=G.CODCOLIGADA AND               F.IDCLIENTEDEPARA=G.IDC' +
        'LIENTEDEPARA AND               G.CODCOLIGADA=H.CODCOLIGADA AND  ' +
        '             G.CODIGOPRDPARA=H.CODIGOPRD AND               F.COD' +
        'CFO=D.CODCFO AND               G.CODIGOPRDDE=C.CODIGOPRD) AS COD' +
        'IGOPRD,         (SELECT H.IDPRD         FROM CRMCLIENTEDEPARAPRO' +
        'DUTO F, CRMDEPARAPRODUTO G, TPRD H         WHERE F.CODCOLIGADA=G' +
        '.CODCOLIGADA AND               F.IDCLIENTEDEPARA=G.IDCLIENTEDEPA' +
        'RA AND               G.CODCOLIGADA=H.CODCOLIGADA AND            ' +
        '   G.CODIGOPRDPARA=H.CODIGOPRD AND               F.CODCFO=D.CODC' +
        'FO AND               G.CODIGOPRDDE=C.CODIGOPRD) AS IDPRD,       ' +
        '  (SELECT H.DESCRICAO         FROM CRMCLIENTEDEPARAPRODUTO F, CR' +
        'MDEPARAPRODUTO G, TPRD H         WHERE F.CODCOLIGADA=G.CODCOLIGA' +
        'DA AND               F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND    ' +
        '           G.CODCOLIGADA=H.CODCOLIGADA AND               G.CODIG' +
        'OPRDPARA=H.CODIGOPRD AND               F.CODCFO=D.CODCFO AND    ' +
        '           G.CODIGOPRDDE=C.CODIGOPRD) AS DESCRICAO,         NULL' +
        ' QTDEPESAGEM,         NULL VALORPESAGEM,         SUM(B.QUANTIDAD' +
        'E) QTDECOMNOTA,         SUM(B.VALORTOTALITEM) VALORCOMNOTA,     ' +
        '    NULL QTDEPESAGEM_COMPRA,         NULL VALORPESAGEM_COMPRA,  ' +
        '       NULL QTDEFRETE,         NULL VALORFRETE,         (SELECT ' +
        'CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO = ' +
        'A.CODCFO) CODCPG  FROM TMOV A, TITMMOV B, TPRD C,  FCFO D, CRMRE' +
        'LAC E, CRMCLIENTEDEPARAPRODUTO F  WHERE A.CODCOLIGADA = B.CODCOL' +
        'IGADA    AND A.IDMOV = B.IDMOV    AND B.CODCOLIGADA = C.CODCOLIG' +
        'ADA    AND B.IDPRD = C.IDPRD    AND A.CODCOLCFO = D.CODCOLIGADA ' +
        '   AND A.CODCFO = D.CODCFO    AND A.CODFILIAL IN (1,5)    AND A.' +
        'CODCOLIGADA = E.CODCOLDESTINO    AND A.IDMOV = E.IDMOVDESTINO   ' +
        ' AND D.CODCOLIGADA = F.CODCOLCFO    AND D.CODCFO = F.CODCFO    A' +
        'ND A.CODCOLIGADA = :CODCOLIGADA    AND A.DATAEMISSAO BETWEEN :DA' +
        'TAINICIAL AND :DATAFINAL    AND A.IDMOV NOT IN (SELECT IDMOV FRO' +
        'M TMOVGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODF' +
        'ILIAL = A.CODFILIAL)    AND A.CODTMV IN ('#39'2.2.10'#39', '#39'2.2.12'#39', '#39'2.' +
        '2.20'#39','#39'2.2.21'#39', '#39'2.2.30'#39')    AND A.STATUS <> '#39'C'#39'    AND A.IDMOV ' +
        'NOT IN (SELECT IDMOVDESTINO FROM TMOVRELAC WHERE TIPORELAC = '#39'V'#39 +
        ')    AND A.CODFILIAL = :CODFILIAL '
      ' '
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, D.CODCFO, D.NOME, C.CODIGO' +
        'PRD, C.IDPRD, C.DESCRICAO, A.CODCFO, A.CODCOLCFO '
      ' UNION '
      
        ' SELECT A.CODFILIAL,         A.CODCOLIGADA,         E.CODCFO,   ' +
        '      E.NOME,         (SELECT H.CODIGOPRD           FROM CRMCLIE' +
        'NTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H           WHERE F' +
        '.CODCOLIGADA=G.CODCOLIGADA AND                 F.IDCLIENTEDEPARA' +
        '=G.IDCLIENTEDEPARA AND                 G.CODCOLIGADA=H.CODCOLIGA' +
        'DA AND                 G.CODIGOPRDPARA=H.CODIGOPRD AND          ' +
        '       F.CODCFO=E.CODCFO AND                 G.CODIGOPRDDE=D.COD' +
        'IGOPRD) AS CODIGOPRD,         (SELECT H.IDPRD           FROM CRM' +
        'CLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H           WHE' +
        'RE F.CODCOLIGADA=G.CODCOLIGADA AND                 F.IDCLIENTEDE' +
        'PARA=G.IDCLIENTEDEPARA AND                 G.CODCOLIGADA=H.CODCO' +
        'LIGADA AND                 G.CODIGOPRDPARA=H.CODIGOPRD AND      ' +
        '           F.CODCFO=E.CODCFO AND                 G.CODIGOPRDDE=D' +
        '.CODIGOPRD) AS IDPRD,         (SELECT H.DESCRICAO           FROM' +
        ' CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H          ' +
        ' WHERE F.CODCOLIGADA=G.CODCOLIGADA AND                 F.IDCLIEN' +
        'TEDEPARA=G.IDCLIENTEDEPARA AND                 G.CODCOLIGADA=H.C' +
        'ODCOLIGADA AND                 G.CODIGOPRDPARA=H.CODIGOPRD AND  ' +
        '               F.CODCFO=E.CODCFO AND                 G.CODIGOPRD' +
        'DE=D.CODIGOPRD) AS DESCRICAO,         CAST(SUM(C.PESOLIQUIDOTOTA' +
        'L / 1000) AS FLOAT) QTDEPESAGEM ,         CAST(SUM((C.PESOLIQUID' +
        'OTOTAL / 1000) * isnull(B.PRECOUNITARIO, 0)) AS FLOAT) as VALORP' +
        'ESAGEM,         NULL QTDECOMNOTA,         NULL VALORCOMNOTA,    ' +
        '     NULL QTDEPESAGEM_COMPRA,         NULL VALORPESAGEM_COMPRA, ' +
        '        NULL QTDEFRETE,         NULL VALORFRETE,         (SELECT' +
        ' CODCPG FROM CRMINDEX WHERE CODCOLCFO = A.CODCOLCFO AND CODCFO =' +
        ' A.CODCFO) CODCPG  FROM CRMMOVIMENTO A, CRMITMMOVIMENTO B, CRMPE' +
        'SAGEM C, TPRD D, FCFO E, CRMCLIENTEDEPARAPRODUTO F  WHERE A.CODC' +
        'OLIGADA = B.CODCOLIGADA    AND A.IDMOV = B.IDMOV    AND B.CODCOL' +
        'IGADA = C.CODCOLIGADA    AND B.IDPESAGEM = C.IDPESAGEM    AND B.' +
        'IDPRD = D.IDPRD    AND B.CODCOLIGADA = D.CODCOLIGADA    AND A.CO' +
        'DCFO = E.CODCFO    AND A.CODCOLCFO = E.CODCOLIGADA    AND A.CODC' +
        'OLIGADA = :CODCOLIGADA    AND E.CODCOLIGADA = F.CODCOLCFO    AND' +
        ' E.CODCFO = F.CODCFO    AND CAST(C.DATAHORACRIACAO AS DATE) BETW' +
        'EEN :DATAINICIAL AND :DATAFINAL    AND A.IDMOV NOT IN (SELECT ID' +
        'MOV FROM CRMMOVIMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCO' +
        'LIGADA AND CODFILIAL = A.CODFILIAL)    AND C.STATUS <> '#39'2'#39'    AN' +
        'D A.TIPOMOVIMENTO = '#39'2'#39'    AND A.CODFILIAL = :CODFILIAL '
      ' '
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGO' +
        'PRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO '
      ' UNION '
      
        '  SELECT A.CODFILIAL,          A.CODCOLIGADA,          E.CODCFO,' +
        '          E.NOME,          D.CODIGOPRD,          D.IDPRD,       ' +
        '   D.DESCRICAO,          NULL QTDEPESAGEM ,          NULL as VAL' +
        'ORPESAGEM,          NULL QTDECOMNOTA,          NULL VALORCOMNOTA' +
        ',          NULL QTDEPESAGEM_COMPRA,          NULL VALORPESAGEM_C' +
        'OMPRA,          CAST (SUM(C.PESOLIQUIDOTOTAL/1000)AS FLOAT) AS Q' +
        'TDEFRETE,          CAST (SUM(CASE WHEN I.IDTIPOVEICULO='#39'1'#39' THEN ' +
        '((C.PESOLIQUIDOTOTAL/1000)* ISNULL(G.VRFRETE,0)) ELSE           ' +
        '          CASE WHEN I.IDTIPOVEICULO='#39'3'#39' THEN ((C.PESOLIQUIDOTOTA' +
        'L/1000)* ISNULL(G.VRFRETE2,0)) ELSE 0 END END )AS FLOAT) AS VALO' +
        'RFRETE,          (SELECT CODCPG FROM CRMINDEX WHERE CODCOLCFO = ' +
        'A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG   FROM CRMMOVIMENTO A,' +
        ' CRMITMMOVIMENTO B, CRMPESAGEM C, TPRD D,         FCFO E, CRMIND' +
        'EX F , CRMITMINDEX G, CRMCLIENTEDEPARAPRODUTO H ,  CRMVEICULO I,' +
        ' CRMVEICULOTRANSPORTADORA J   WHERE  A.CODCOLIGADA = B.CODCOLIGA' +
        'DA          AND A.IDMOV = B.IDMOV          AND B.CODCOLIGADA = C' +
        '.CODCOLIGADA          AND B.IDPESAGEM = C.IDPESAGEM          AND' +
        ' B.IDPRD = D.IDPRD          AND B.CODCOLIGADA = D.CODCOLIGADA   ' +
        '       AND A.CODCFO = E.CODCFO          AND A.CODCOLCFO = E.CODC' +
        'OLIGADA          AND A.CODCFO = F.CODCFO          AND A.CODCOLIG' +
        'ADA = F.CODCOLIGADA          AND F.CODCOLIGADA = G.CODCOLIGADA  ' +
        '        AND F.IDINDEX = G.IDINDEX          AND G.CODCOLIGADA = C' +
        '.CODCOLIGADA          AND E.CODCOLIGADA = H.CODCOLCFO          A' +
        'ND E.CODCFO = H.CODCFO          AND C.CODCOLIGADA=I.CODCOLIGADA ' +
        '         AND C.IDVEICULO=I.IDVEICULO          AND I.CODCOLIGADA=' +
        'J.CODCOLIGADA          AND I.IDVEICULO=J.IDVEICULO          AND ' +
        'J.CODTRANSPORTADORA='#39'000032'#39'          AND CAST(G.IDPRD2 AS VARCH' +
        'AR ) + '#39'-'#39' + CAST(ROUND(B.VROP1, 2) AS VARCHAR) = B.IDPRD2      ' +
        '    AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOVIMENTOGERENCIALG' +
        'ERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODFILIAL = A.CODFIL' +
        'IAL)          AND C.IDPESAGEM NOT IN (SELECT IDPESAGEM FROM CRMP' +
        'ESAGEMGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODF' +
        'ILIAL = A.CODFILIAL)          AND A.CODCOLIGADA = :CODCOLIGADA  ' +
        '        AND C.DATACRIACAO BETWEEN :DATAINICIAL AND :DATAFINAL   ' +
        '       AND A.CODFILIAL = :CODFILIAL          AND A.TIPOMOVIMENTO' +
        '<>'#39'3'#39'          AND C.STATUS <> '#39'2'#39' '
      '  '
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGO' +
        'PRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO '
      ' UNION '
      
        '  SELECT A.CODFILIAL,          A.CODCOLIGADA,          E.CODCFO,' +
        '          E.NOME,          (SELECT H.CODIGOPRD           FROM CR' +
        'MCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H           WH' +
        'ERE F.CODCOLIGADA=G.CODCOLIGADA AND                 F.IDCLIENTED' +
        'EPARA=G.IDCLIENTEDEPARA AND                 G.CODCOLIGADA=H.CODC' +
        'OLIGADA AND                 G.CODIGOPRDPARA=H.CODIGOPRD AND     ' +
        '            F.CODCFO=E.CODCFO AND                 G.CODIGOPRDDE=' +
        'D.CODIGOPRD) AS CODIGOPRD,          (SELECT H.IDPRD           FR' +
        'OM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H        ' +
        '   WHERE F.CODCOLIGADA=G.CODCOLIGADA AND                 F.IDCLI' +
        'ENTEDEPARA=G.IDCLIENTEDEPARA AND                 G.CODCOLIGADA=H' +
        '.CODCOLIGADA AND                 G.CODIGOPRDPARA=H.CODIGOPRD AND' +
        '                 F.CODCFO=E.CODCFO AND                 G.CODIGOP' +
        'RDDE=D.CODIGOPRD) AS IDPRD,           (SELECT H.DESCRICAO       ' +
        '     FROM CRMCLIENTEDEPARAPRODUTO F, CRMDEPARAPRODUTO G, TPRD H ' +
        '           WHERE F.CODCOLIGADA=G.CODCOLIGADA AND                ' +
        '  F.IDCLIENTEDEPARA=G.IDCLIENTEDEPARA AND                  G.COD' +
        'COLIGADA=H.CODCOLIGADA AND                  G.CODIGOPRDPARA=H.CO' +
        'DIGOPRD AND                  F.CODCFO=E.CODCFO AND              ' +
        '    G.CODIGOPRDDE=D.CODIGOPRD) AS DESCRICAO,            NULL QTD' +
        'EPESAGEM ,            NULL VALORPESAGEM,            NULL QTDECOM' +
        'NOTA,             NULL VALORCOMNOTA ,            CAST(SUM(C.PESO' +
        'LIQUIDOTOTAL / 1000) AS FLOAT) QTDEPESAGEM_COMPRA ,            C' +
        'AST(SUM((C.PESOLIQUIDOTOTAL / 1000) * ISNULL(B.PRECOUNITARIO, 0)' +
        ') AS FLOAT) as VALORPESAGEM_COMPRA,         NULL QTDEFRETE,     ' +
        '    NULL VALORFRETE,         (SELECT CODCPG FROM CRMINDEX WHERE ' +
        'CODCOLCFO = A.CODCOLCFO AND CODCFO = A.CODCFO) CODCPG  FROM CRMM' +
        'OVIMENTO A, CRMITMMOVIMENTO B, CRMPESAGEM C,       TPRD D, FCFO ' +
        'E, CRMCLIENTEDEPARAPRODUTO F  WHERE    A.CODCOLIGADA = B.CODCOLI' +
        'GADA       AND A.IDMOV = B.IDMOV       AND B.CODCOLIGADA = C.COD' +
        'COLIGADA       AND B.IDPESAGEM = C.IDPESAGEM       AND B.IDPRD =' +
        ' D.IDPRD       AND B.CODCOLIGADA = D.CODCOLIGADA       AND A.COD' +
        'CFO = E.CODCFO       AND A.CODCOLCFO = E.CODCOLIGADA       AND A' +
        '.CODCOLIGADA = :CODCOLIGADA       AND E.CODCOLIGADA = F.CODCOLCF' +
        'O       AND E.CODCFO = F.CODCFO       AND A.TIPOMOVIMENTO = '#39'3'#39' ' +
        '      AND CAST(C.DATAHORACRIACAO AS DATE) BETWEEN :DATAINICIAL A' +
        'ND :DATAFINAL       AND A.IDMOV NOT IN (SELECT IDMOV FROM CRMMOV' +
        'IMENTOGERENCIALGERADO WHERE CODCOLIGADA = A.CODCOLIGADA AND CODF' +
        'ILIAL = A.CODFILIAL)       AND C.STATUS <> '#39'2'#39'       AND A.CODFI' +
        'LIAL = :CODFILIAL '
      '  '
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, E.CODCFO, E.NOME, D.CODIGO' +
        'PRD, D.IDPRD, D.DESCRICAO, A.CODCFO, A.CODCOLCFO '
      ' ) A WHERE 1 = 1 '
      
        ' GROUP BY A.CODFILIAL, A.CODCOLIGADA, A.CODCFO, A.NOME, A.CODIGO' +
        'PRD, A.IDPRD, A.DESCRICAO, A.CODCPG  ORDER BY 1, 3'
      '')
    Left = 192
    Top = 426
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODFILIAL'
        ParamType = ptInput
      end>
    object qRelDemonstrativoFreteCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
    end
    object qRelDemonstrativoFreteCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
    end
    object qRelDemonstrativoFreteCODCFO: TStringField
      FieldName = 'CODCFO'
      FixedChar = True
      Size = 25
    end
    object qRelDemonstrativoFreteNOME: TStringField
      FieldName = 'NOME'
      FixedChar = True
      Size = 60
    end
    object qRelDemonstrativoFreteCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      FixedChar = True
      Size = 30
    end
    object qRelDemonstrativoFreteIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object qRelDemonstrativoFreteDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      FixedChar = True
      Size = 240
    end
    object qRelDemonstrativoFreteCODCPG: TStringField
      FieldName = 'CODCPG'
      FixedChar = True
      Size = 10
    end
    object qRelDemonstrativoFreteQTDEPESAGEM: TFloatField
      FieldName = 'QTDEPESAGEM'
    end
    object qRelDemonstrativoFreteVALORPESAGEM: TFloatField
      FieldName = 'VALORPESAGEM'
    end
    object qRelDemonstrativoFreteQTDECOMNOTA: TFloatField
      FieldName = 'QTDECOMNOTA'
    end
    object qRelDemonstrativoFreteVALORCOMNOTA: TFloatField
      FieldName = 'VALORCOMNOTA'
    end
    object qRelDemonstrativoFreteQTDEPESAGEM_COMPRA: TFloatField
      FieldName = 'QTDEPESAGEM_COMPRA'
    end
    object qRelDemonstrativoFreteVALORPESAGEM_COMPRA: TFloatField
      FieldName = 'VALORPESAGEM_COMPRA'
    end
    object qRelDemonstrativoFreteQTDEFRETE: TFloatField
      FieldName = 'QTDEFRETE'
    end
    object qRelDemonstrativoFreteVALORFRETE: TFloatField
      FieldName = 'VALORFRETE'
    end
    object qRelDemonstrativoFreteQTDEDIFERENCA: TFloatField
      FieldName = 'QTDEDIFERENCA'
    end
    object qRelDemonstrativoFreteVALORDIFERENCA: TFloatField
      FieldName = 'VALORDIFERENCA'
    end
  end
  object ppDBRelDemonstrativoCompra: TppDBPipeline
    DataSource = dsRelDemonstrativoCompra
    UserName = 'DBRelDemonstrativoCompra'
    Left = 336
    Top = 352
    object ppDBRelDemonstrativoComprappField1: TppField
      Alignment = taRightJustify
      FieldAlias = 'CODFILIAL'
      FieldName = 'CODFILIAL'
      FieldLength = 0
      DataType = dtInteger
      DisplayWidth = 0
      Position = 0
    end
    object ppDBRelDemonstrativoComprappField2: TppField
      Alignment = taRightJustify
      FieldAlias = 'CODCOLIGADA'
      FieldName = 'CODCOLIGADA'
      FieldLength = 0
      DataType = dtInteger
      DisplayWidth = 10
      Position = 1
    end
    object ppDBRelDemonstrativoComprappField3: TppField
      FieldAlias = 'CODCFO'
      FieldName = 'CODCFO'
      FieldLength = 25
      DisplayWidth = 25
      Position = 2
    end
    object ppDBRelDemonstrativoComprappField4: TppField
      FieldAlias = 'NOME'
      FieldName = 'NOME'
      FieldLength = 60
      DisplayWidth = 60
      Position = 3
    end
    object ppDBRelDemonstrativoComprappField5: TppField
      FieldAlias = 'CODIGOPRD'
      FieldName = 'CODIGOPRD'
      FieldLength = 30
      DisplayWidth = 30
      Position = 4
    end
    object ppDBRelDemonstrativoComprappField6: TppField
      Alignment = taRightJustify
      FieldAlias = 'IDPRD'
      FieldName = 'IDPRD'
      FieldLength = 0
      DataType = dtInteger
      DisplayWidth = 10
      Position = 5
    end
    object ppDBRelDemonstrativoComprappField7: TppField
      FieldAlias = 'DESCRICAO'
      FieldName = 'DESCRICAO'
      FieldLength = 240
      DisplayWidth = 240
      Position = 6
    end
    object ppDBRelDemonstrativoComprappField8: TppField
      FieldAlias = 'CODCPG'
      FieldName = 'CODCPG'
      FieldLength = 10
      DisplayWidth = 10
      Position = 7
    end
    object ppDBRelDemonstrativoComprappField9: TppField
      Alignment = taRightJustify
      FieldAlias = 'QTDEPESAGEM'
      FieldName = 'QTDEPESAGEM'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 8
    end
    object ppDBRelDemonstrativoComprappField10: TppField
      Alignment = taRightJustify
      FieldAlias = 'VALORPESAGEM'
      FieldName = 'VALORPESAGEM'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 9
    end
    object ppDBRelDemonstrativoComprappField11: TppField
      Alignment = taRightJustify
      FieldAlias = 'QTDECOMNOTA'
      FieldName = 'QTDECOMNOTA'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 10
    end
    object ppDBRelDemonstrativoComprappField12: TppField
      Alignment = taRightJustify
      FieldAlias = 'VALORCOMNOTA'
      FieldName = 'VALORCOMNOTA'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 11
    end
    object ppDBRelDemonstrativoComprappField13: TppField
      Alignment = taRightJustify
      FieldAlias = 'QTDEPESAGEM_COMPRA'
      FieldName = 'QTDEPESAGEM_COMPRA'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 12
    end
    object ppDBRelDemonstrativoComprappField14: TppField
      Alignment = taRightJustify
      FieldAlias = 'VALORPESAGEM_COMPRA'
      FieldName = 'VALORPESAGEM_COMPRA'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 13
    end
    object ppDBRelDemonstrativoComprappField15: TppField
      Alignment = taRightJustify
      FieldAlias = 'QTDEFRETE'
      FieldName = 'QTDEFRETE'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 14
    end
    object ppDBRelDemonstrativoComprappField16: TppField
      Alignment = taRightJustify
      FieldAlias = 'VALORFRETE'
      FieldName = 'VALORFRETE'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 15
    end
    object ppDBRelDemonstrativoComprappField17: TppField
      Alignment = taRightJustify
      FieldAlias = 'QTDEDIFERENCA'
      FieldName = 'QTDEDIFERENCA'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 16
    end
    object ppDBRelDemonstrativoComprappField18: TppField
      Alignment = taRightJustify
      FieldAlias = 'VALORDIFERENCA'
      FieldName = 'VALORDIFERENCA'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 17
    end
  end
  object ppDBRelDemonstrativoFrete: TppDBPipeline
    DataSource = dsRelDemonstrativoFrete
    UserName = 'DBRelDemonstrativoFrete'
    Left = 336
    Top = 424
    object ppDBRelDemonstrativoFreteppField1: TppField
      Alignment = taRightJustify
      FieldAlias = 'CODFILIAL'
      FieldName = 'CODFILIAL'
      FieldLength = 0
      DataType = dtInteger
      DisplayWidth = 0
      Position = 0
    end
    object ppDBRelDemonstrativoFreteppField2: TppField
      Alignment = taRightJustify
      FieldAlias = 'CODCOLIGADA'
      FieldName = 'CODCOLIGADA'
      FieldLength = 0
      DataType = dtInteger
      DisplayWidth = 10
      Position = 1
    end
    object ppDBRelDemonstrativoFreteppField3: TppField
      FieldAlias = 'CODCFO'
      FieldName = 'CODCFO'
      FieldLength = 25
      DisplayWidth = 25
      Position = 2
    end
    object ppDBRelDemonstrativoFreteppField4: TppField
      FieldAlias = 'NOME'
      FieldName = 'NOME'
      FieldLength = 60
      DisplayWidth = 60
      Position = 3
    end
    object ppDBRelDemonstrativoFreteppField5: TppField
      FieldAlias = 'CODIGOPRD'
      FieldName = 'CODIGOPRD'
      FieldLength = 30
      DisplayWidth = 30
      Position = 4
    end
    object ppDBRelDemonstrativoFreteppField6: TppField
      Alignment = taRightJustify
      FieldAlias = 'IDPRD'
      FieldName = 'IDPRD'
      FieldLength = 0
      DataType = dtInteger
      DisplayWidth = 10
      Position = 5
    end
    object ppDBRelDemonstrativoFreteppField7: TppField
      FieldAlias = 'DESCRICAO'
      FieldName = 'DESCRICAO'
      FieldLength = 240
      DisplayWidth = 240
      Position = 6
    end
    object ppDBRelDemonstrativoFreteppField8: TppField
      FieldAlias = 'CODCPG'
      FieldName = 'CODCPG'
      FieldLength = 10
      DisplayWidth = 10
      Position = 7
    end
    object ppDBRelDemonstrativoFreteppField9: TppField
      Alignment = taRightJustify
      FieldAlias = 'QTDEPESAGEM'
      FieldName = 'QTDEPESAGEM'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 8
    end
    object ppDBRelDemonstrativoFreteppField10: TppField
      Alignment = taRightJustify
      FieldAlias = 'VALORPESAGEM'
      FieldName = 'VALORPESAGEM'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 9
    end
    object ppDBRelDemonstrativoFreteppField11: TppField
      Alignment = taRightJustify
      FieldAlias = 'QTDECOMNOTA'
      FieldName = 'QTDECOMNOTA'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 10
    end
    object ppDBRelDemonstrativoFreteppField12: TppField
      Alignment = taRightJustify
      FieldAlias = 'VALORCOMNOTA'
      FieldName = 'VALORCOMNOTA'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 11
    end
    object ppDBRelDemonstrativoFreteppField13: TppField
      Alignment = taRightJustify
      FieldAlias = 'QTDEPESAGEM_COMPRA'
      FieldName = 'QTDEPESAGEM_COMPRA'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 12
    end
    object ppDBRelDemonstrativoFreteppField14: TppField
      Alignment = taRightJustify
      FieldAlias = 'VALORPESAGEM_COMPRA'
      FieldName = 'VALORPESAGEM_COMPRA'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 13
    end
    object ppDBRelDemonstrativoFreteppField15: TppField
      Alignment = taRightJustify
      FieldAlias = 'QTDEFRETE'
      FieldName = 'QTDEFRETE'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 14
    end
    object ppDBRelDemonstrativoFreteppField16: TppField
      Alignment = taRightJustify
      FieldAlias = 'VALORFRETE'
      FieldName = 'VALORFRETE'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 15
    end
    object ppDBRelDemonstrativoFreteppField17: TppField
      Alignment = taRightJustify
      FieldAlias = 'QTDEDIFERENCA'
      FieldName = 'QTDEDIFERENCA'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 16
    end
    object ppDBRelDemonstrativoFreteppField18: TppField
      Alignment = taRightJustify
      FieldAlias = 'VALORDIFERENCA'
      FieldName = 'VALORDIFERENCA'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 17
    end
  end
  object dsVisaoResumoFrete: TDataSource
    DataSet = qVisaoResumoFrete
    Left = 720
    Top = 212
  end
  object qVisaoResumoFrete: TQuery
    AfterOpen = qVisaoResumoAfterOpen
    DatabaseName = 'BD'
    SQL.Strings = (
      
        ' SELECT X.CODCOLIGADA,         X.TRANSPORTADORA,         X.CODCF' +
        'O_TRA,         SUM(X.PESOLIQUIDOTOTAL) QTDE,         SUM(X.FRETE' +
        'BRUTO)VALOR    FROM(          SELECT A.CODCOLIGADA,             ' +
        '    H.NOME TRANSPORTADORA,                 (SELECT J.CODCFO FROM' +
        ' FCFO J (NOLOCK) WHERE J.CODCOLIGADA = H.CODCOLCFO AND H.CODCFO ' +
        '= J.CODCFO) CODCFO_TRA,                 C.DATACRIACAO,          ' +
        '       F.CODCFO,                 F.NOMEFANTASIA NOME,           ' +
        '      (C.PESOLIQUIDOTOTAL / 1000 ) PESOLIQUIDOTOTAL,            ' +
        '     E.PLACA PLACA,                 D.CODIGOPRD,                ' +
        ' D.NOMEFANTASIA PRODUTO,                 D.CODTB4FAT CODTB1FLX, ' +
        '                A.CODFILIAL,                 CASE               ' +
        '    WHEN D.CODIGOPRD IN ('#39'01.00001'#39') THEN                     (A' +
        '.VALORFRETE2 * ( C.PESOLIQUIDOTOTAL / 1000) ) * I.FATOR1        ' +
        '           WHEN D.CODIGOPRD IN ('#39'01.00010'#39','#39'01.00040'#39') THEN     ' +
        '                (A.VALORFRETE2 * ( C.PESOLIQUIDOTOTAL / 1000) ) ' +
        '* I.FATOR2                   WHEN D.CODIGOPRD IN ('#39'01.00013'#39','#39'01' +
        '.00014'#39') THEN                     (A.VALORFRETE2 * ( C.PESOLIQUI' +
        'DOTOTAL / 1000) ) * I.FATOR3                   ELSE 0           ' +
        '      END AS FRETEBRUTO           FROM CRMMOVIMENTO A,          ' +
        '      CRMITMMOVIMENTO B,                CRMPESAGEM C,           ' +
        '     TPRD D,                CRMVEICULO E,                FCFO F,' +
        '                CRMVEICULOTRANSPORTADORA G,                CRMTR' +
        'ANSPORTADORA H,                CRMPARAMETROS I          WHERE A.' +
        'CODCOLIGADA = B.CODCOLIGADA            AND A.IDMOV = B.IDMOV    ' +
        '        AND B.CODCOLIGADA = C.CODCOLIGADA            AND B.IDPES' +
        'AGEM = C.IDPESAGEM            AND B.CODCOLIGADA = D.CODCOLIGADA ' +
        '           AND B.IDPRD = D.IDPRD            AND C.CODCOLIGADA = ' +
        'E.CODCOLIGADA            AND C.IDVEICULO = E.IDVEICULO          ' +
        '  AND A.CODCOLCFO = F.CODCOLIGADA            AND A.CODCFO = F.CO' +
        'DCFO            AND E.CODCOLIGADA = G.CODCOLIGADA            AND' +
        ' E.IDVEICULO = G.IDVEICULO            AND G.CODCOLIGADA = H.CODC' +
        'OLIGADA            AND G.CODTRANSPORTADORA = H.CODTRANSPORTADORA' +
        '            AND A.CODCOLIGADA = I.CODCOLIGADA            AND A.C' +
        'ODFILIAL = C.CODFILIAL            AND A.TIPOMOVIMENTO <> '#39'3'#39'    ' +
        '        AND A.VALORFRETE2 > 0            AND C.STATUS <> 2      ' +
        '      AND C.CODFILIAL in (1,5)            AND H.CONTROLAFRETE = ' +
        #39'S'#39'            AND C.DATACRIACAO BETWEEN :DATAINICIAL AND :DATAF' +
        'INAL            AND A.CODCOLIGADA = :CODCOLIGADA           AND I' +
        'SNULL(H.CONTROLAFRETE,'#39'S'#39') = '#39'S'#39') X '
      
        ' GROUP BY X.CODCOLIGADA, X.TRANSPORTADORA, X.CODCFO_TRA  ORDER B' +
        'Y X.CODCOLIGADA, X.TRANSPORTADORA, X.CODCFO_TRA ')
    Left = 720
    Top = 154
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    object qVisaoResumoFreteCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
    end
    object qVisaoResumoFreteTRANSPORTADORA: TStringField
      Tag = 1
      DisplayLabel = 'Transportadora'
      FieldName = 'TRANSPORTADORA'
      FixedChar = True
      Size = 100
    end
    object qVisaoResumoFreteCODCFO_TRA: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo CFO'
      FieldName = 'CODCFO_TRA'
      FixedChar = True
      Size = 25
    end
    object qVisaoResumoFreteQTDE: TFloatField
      Tag = 1
      DisplayLabel = 'Quantidade'
      FieldName = 'QTDE'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoResumoFreteVALOR: TFloatField
      Tag = 1
      DisplayLabel = 'Valor'
      FieldName = 'VALOR'
      DisplayFormat = '###,###,##0.00'
    end
  end
  object qVisaoDetalheFrete: TQuery
    AfterOpen = qVisaoDetalheAfterOpen
    DatabaseName = 'BD'
    SQL.Strings = (
      
        ' SELECT X.CODCOLIGADA,         X.CODFILIAL,         X.TRANSPORTA' +
        'DORA,         X.CODCPG,         X.CODCCUSTO,         X.PRODUTO, ' +
        '        X.CODCFO_TRA,         X.CODTB1FLX,         (SELECT K.DES' +
        'CRICAO FROM FTB1 K WHERE K.CODCOLIGADA = X.CODCOLIGADA AND K.COD' +
        'TB1FLX = X.CODTB1FLX)DESCRICAO,         SUM(X.PESOLIQUIDOTOTAL) ' +
        'QTDE,         SUM(X.FRETEBRUTO)VALOR    FROM ( SELECT A.CODCOLIG' +
        'ADA,                  A.CODFILIAL,                  H.NOME TRANS' +
        'PORTADORA,                  H.CODCPG,                  H.CODCCUS' +
        'TO,                  (SELECT J.CODCFO FROM FCFO J WHERE J.CODCOL' +
        'IGADA = H.CODCOLCFO AND H.CODCFO = J.CODCFO) CODCFO_TRA,        ' +
        '          C.DATACRIACAO,                  F.CODCFO,             ' +
        '     F.NOMEFANTASIA NOME,                  (C.PESOLIQUIDOTOTAL /' +
        ' 1000 ) PESOLIQUIDOTOTAL,                  E.PLACA PLACA,       ' +
        '           CASE WHEN D.CODIGOPRD IN ('#39'01.00010'#39', '#39'01.00040'#39') THE' +
        'N '#39'01.00010'#39'                       WHEN D.CODIGOPRD IN ('#39'01.0001' +
        '3'#39', '#39'01.00014'#39') THEN '#39'01.00013'#39'                       WHEN D.COD' +
        'IGOPRD = '#39'01.00001'#39' THEN D.CODIGOPRD                       ELSE ' +
        #39'O'#39'                  END AS CODIGOPRD,                  CASE WHE' +
        'N D.CODIGOPRD IN ('#39'01.00010'#39', '#39'01.00040'#39')THEN '#39'PEDRA BRITADA (LA' +
        'J'#195'O)'#39'                       WHEN D.CODIGOPRD IN ('#39'01.00013'#39', '#39'01' +
        '.00014'#39')THEN '#39'LAJ'#195'O BRUTO'#39'                       WHEN D.CODIGOPR' +
        'D = '#39'01.00001'#39' THEN D.NOMEFANTASIA                       ELSE  '#39 +
        'O'#39'                  END  AS  PRODUTO,                  D.CODTB4F' +
        'AT CODTB1FLX,                  CASE                    WHEN D.CO' +
        'DIGOPRD IN ('#39'01.00001'#39') THEN                      (A.VALORFRETE2' +
        ' * ( C.PESOLIQUIDOTOTAL / 1000) ) * I.FATOR1                    ' +
        'WHEN D.CODIGOPRD IN ('#39'01.00010'#39','#39'01.00040'#39') THEN                ' +
        '      (A.VALORFRETE2 * ( C.PESOLIQUIDOTOTAL / 1000) ) * I.FATOR2' +
        '                    WHEN D.CODIGOPRD IN ('#39'01.00013'#39','#39'01.00014'#39') ' +
        'THEN                      (A.VALORFRETE2 * ( C.PESOLIQUIDOTOTAL ' +
        '/ 1000) ) * I.FATOR3                    ELSE 0                  ' +
        'END AS FRETEBRUTO             FROM CRMMOVIMENTO A,              ' +
        '    CRMITMMOVIMENTO B,                  CRMPESAGEM C,           ' +
        '       TPRD D,                  CRMVEICULO E,                  F' +
        'CFO F,                  CRMVEICULOTRANSPORTADORA G,             ' +
        '     CRMTRANSPORTADORA H,                  CRMPARAMETROS I      ' +
        '      WHERE A.CODCOLIGADA = B.CODCOLIGADA              AND A.IDM' +
        'OV = B.IDMOV              AND B.CODCOLIGADA = C.CODCOLIGADA     ' +
        '         AND B.IDPESAGEM = C.IDPESAGEM              AND B.CODCOL' +
        'IGADA = D.CODCOLIGADA              AND B.IDPRD = D.IDPRD        ' +
        '      AND C.CODCOLIGADA = E.CODCOLIGADA              AND C.IDVEI' +
        'CULO = E.IDVEICULO              AND A.CODCOLCFO = F.CODCOLIGADA ' +
        '             AND A.CODCFO = F.CODCFO              AND E.CODCOLIG' +
        'ADA = G.CODCOLIGADA              AND E.IDVEICULO = G.IDVEICULO  ' +
        '            AND G.CODCOLIGADA = H.CODCOLIGADA              AND G' +
        '.CODTRANSPORTADORA = H.CODTRANSPORTADORA              AND A.CODC' +
        'OLIGADA = I.CODCOLIGADA              AND A.CODFILIAL = C.CODFILI' +
        'AL              AND A.TIPOMOVIMENTO <> '#39'3'#39'              AND A.VA' +
        'LORFRETE2 > 0              AND C.STATUS <> 2              AND C.' +
        'CODFILIAL IN (1,5)              AND H.CONTROLAFRETE = '#39'S'#39'       ' +
        '       AND A.CODCOLIGADA = :CODCOLIGADA              AND C.DATAC' +
        'RIACAO BETWEEN :DATAINICIAL AND :DATAFINAL              AND ISNU' +
        'LL(H.CONTROLAFRETE, '#39'S'#39') = '#39'S'#39') X     WHERE X.CODCFO_TRA = :CODC' +
        'FO_TRA '
      
        ' GROUP BY X.CODCOLIGADA, X.CODFILIAL, X.TRANSPORTADORA, X.CODCPG' +
        ', X.CODCCUSTO, X.PRODUTO, X.CODCFO_TRA, X.CODTB1FLX  ORDER BY X.' +
        'CODCOLIGADA, X.CODFILIAL, X.TRANSPORTADORA, X.CODCPG, X.CODCCUST' +
        'O, X.PRODUTO, X.CODCFO_TRA, X.CODTB1FLX ')
    Left = 841
    Top = 156
    ParamData = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAINICIAL'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DATAFINAL'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'CODCFO_TRA'
        ParamType = ptInput
      end>
    object qVisaoDetalheFreteCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
    end
    object qVisaoDetalheFreteCODFILIAL: TSmallintField
      Tag = 1
      DisplayLabel = 'Filial'
      FieldName = 'CODFILIAL'
    end
    object qVisaoDetalheFreteTRANSPORTADORA: TStringField
      Tag = 1
      DisplayLabel = 'Transportadora'
      FieldName = 'TRANSPORTADORA'
      FixedChar = True
      Size = 100
    end
    object qVisaoDetalheFreteCODCPG: TStringField
      Tag = 1
      DisplayLabel = 'Condi'#231#227'o Pagto'
      FieldName = 'CODCPG'
      FixedChar = True
      Size = 5
    end
    object qVisaoDetalheFreteCODCCUSTO: TStringField
      Tag = 1
      DisplayLabel = 'Centro Custo'
      FieldName = 'CODCCUSTO'
      FixedChar = True
      Size = 25
    end
    object qVisaoDetalheFretePRODUTO: TStringField
      Tag = 1
      DisplayLabel = 'Produto'
      FieldName = 'PRODUTO'
      FixedChar = True
      Size = 100
    end
    object qVisaoDetalheFreteCODCFO_TRA: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo CFO'
      FieldName = 'CODCFO_TRA'
      FixedChar = True
      Size = 25
    end
    object qVisaoDetalheFreteCODTB1FLX: TStringField
      Tag = 1
      DisplayLabel = 'Plano Financeiro'
      FieldName = 'CODTB1FLX'
      FixedChar = True
      Size = 10
    end
    object qVisaoDetalheFreteDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o Plano'
      FieldName = 'DESCRICAO'
      FixedChar = True
      Size = 40
    end
    object qVisaoDetalheFreteQTDE: TFloatField
      Tag = 1
      DisplayLabel = 'Quantidade'
      FieldName = 'QTDE'
      DisplayFormat = '###,###,##0.00'
    end
    object qVisaoDetalheFreteVALOR: TFloatField
      Tag = 1
      DisplayLabel = 'Valor'
      FieldName = 'VALOR'
      DisplayFormat = '###,###,##0.00'
    end
  end
  object dsVisaoDetalheFrete: TDataSource
    DataSet = qVisaoDetalheFrete
    Left = 840
    Top = 212
  end
  object pprRelGerencialFretePagar: TppReport
    AutoStop = False
    DataPipeline = ppdbRelGerencialFretePagar
    PrinterSetup.BinName = 'Default'
    PrinterSetup.DocumentName = 'Report'
    PrinterSetup.PaperName = 'A4'
    PrinterSetup.PrinterName = 'Default'
    PrinterSetup.SaveDeviceSettings = False
    PrinterSetup.mmMarginBottom = 6350
    PrinterSetup.mmMarginLeft = 6350
    PrinterSetup.mmMarginRight = 6350
    PrinterSetup.mmMarginTop = 6350
    PrinterSetup.mmPaperHeight = 297000
    PrinterSetup.mmPaperWidth = 210000
    PrinterSetup.PaperSize = 9
    Units = utMillimeters
    AllowPrintToArchive = True
    AllowPrintToFile = True
    DeviceType = 'Screen'
    EmailSettings.ReportFormat = 'PDF'
    OutlineSettings.CreateNode = False
    OutlineSettings.CreatePageNodes = False
    OutlineSettings.Enabled = False
    OutlineSettings.Visible = False
    PDFSettings.EmbedFontOptions = []
    PreviewFormSettings.WindowState = wsMaximized
    PreviewFormSettings.ZoomSetting = zs100Percent
    TextSearchSettings.DefaultString = '<FindText>'
    TextSearchSettings.Enabled = True
    Left = 594
    Top = 212
    Version = '11.06'
    mmColumnWidth = 0
    DataPipelineName = 'ppdbRelGerencialFretePagar'
    object ppHeaderBand4: TppHeaderBand
      BeforeGenerate = ppHeaderBand4BeforeGenerate
      mmBottomOffset = 0
      mmHeight = 34660
      mmPrintPosition = 0
      object ppShape22: TppShape
        UserName = 'Shape4'
        ParentWidth = True
        mmHeight = 16933
        mmLeft = 0
        mmTop = 0
        mmWidth = 197300
        BandType = 0
      end
      object ppLabel75: TppLabel
        UserName = 'Label1'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Relat'#243'rio Gerencial de Fechamento de Frete '#224' Pagar'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 14
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 5842
        mmLeft = 2646
        mmTop = 2117
        mmWidth = 166952
        BandType = 0
      end
      object ppLabel76: TppLabel
        UserName = 'Label9'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Data - '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 171980
        mmTop = 2117
        mmWidth = 8731
        BandType = 0
      end
      object ppSystemVariable10: TppSystemVariable
        UserName = 'SystemVariable1'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 181240
        mmTop = 2117
        mmWidth = 14023
        BandType = 0
      end
      object ppLabel77: TppLabel
        UserName = 'Label10'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Hora - '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 171980
        mmTop = 6879
        mmWidth = 8996
        BandType = 0
      end
      object ppSystemVariable11: TppSystemVariable
        UserName = 'SystemVariable2'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        VarType = vtTime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 181240
        mmTop = 6879
        mmWidth = 11113
        BandType = 0
      end
      object ppLabel78: TppLabel
        UserName = 'Label14'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'P'#225'gina - '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 171980
        mmTop = 11642
        mmWidth = 11906
        BandType = 0
      end
      object ppSystemVariable12: TppSystemVariable
        UserName = 'SystemVariable3'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        VarType = vtPageNo
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = []
        Transparent = True
        mmHeight = 3175
        mmLeft = 184415
        mmTop = 11642
        mmWidth = 1588
        BandType = 0
      end
      object ppShape24: TppShape
        UserName = 'Shape2'
        Brush.Style = bsClear
        mmHeight = 8202
        mmLeft = 0
        mmTop = 20373
        mmWidth = 47890
        BandType = 0
      end
      object ppLabel79: TppLabel
        UserName = 'Label19'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Per'#237'odo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 10
        Font.Style = [fsBold]
        TextAlignment = taCentered
        mmHeight = 4233
        mmLeft = 1323
        mmTop = 17992
        mmWidth = 15610
        BandType = 0
      end
      object pplbPeriodo3: TppLabel
        UserName = 'Label201'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = '00/00/0000 '#224' 00/00/00000'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = []
        mmHeight = 3704
        mmLeft = 2381
        mmTop = 23019
        mmWidth = 43127
        BandType = 0
      end
      object pplbQuinzena2: TppLabel
        UserName = 'lbQuinzena'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = '1'#170' quinzena M'#234's'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4144959
        Font.Name = 'Arial'
        Font.Size = 11
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 4657
        mmLeft = 2646
        mmTop = 10319
        mmWidth = 166952
        BandType = 0
      end
      object ppShape30: TppShape
        UserName = 'Shape15'
        Brush.Color = 14144214
        Pen.Color = 4737098
        Shape = stRoundRect
        mmHeight = 5556
        mmLeft = 145786
        mmTop = 24342
        mmWidth = 23813
        BandType = 0
      end
      object ppLabel86: TppLabel
        UserName = 'Label40'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Frete'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4868682
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 147109
        mmTop = 25400
        mmWidth = 21167
        BandType = 0
      end
      object ppLabel95: TppLabel
        UserName = 'Label41'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Valor'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 161132
        mmTop = 30692
        mmWidth = 7144
        BandType = 0
      end
      object ppLine3: TppLine
        UserName = 'Line1'
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Weight = 0.750000000000000000
        mmHeight = 265
        mmLeft = 794
        mmTop = 34131
        mmWidth = 195527
        BandType = 0
      end
      object ppLabel96: TppLabel
        UserName = 'Label2'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'C'#243'digo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 1058
        mmTop = 30692
        mmWidth = 9790
        BandType = 0
      end
      object ppLabel97: TppLabel
        UserName = 'Label4'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Descri'#231#227'o'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3440
        mmLeft = 12965
        mmTop = 30692
        mmWidth = 13494
        BandType = 0
      end
      object ppShape31: TppShape
        UserName = 'Shape26'
        Brush.Color = 13628377
        Pen.Color = 4737098
        Shape = stRoundRect
        mmHeight = 5556
        mmLeft = 172509
        mmTop = 24342
        mmWidth = 23283
        BandType = 0
      end
      object ppLabel98: TppLabel
        UserName = 'Label402'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Vencimento'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4868682
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 173832
        mmTop = 25400
        mmWidth = 20638
        BandType = 0
      end
      object ppLabel99: TppLabel
        UserName = 'Label68'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        Transparent = True
        mmHeight = 3387
        mmLeft = 188384
        mmTop = 30692
        mmWidth = 6096
        BandType = 0
      end
    end
    object ppDetailBand7: TppDetailBand
      BeforeGenerate = ppDetailBand7BeforeGenerate
      PrintHeight = phDynamic
      mmBottomOffset = 0
      mmHeight = 3440
      mmPrintPosition = 0
      object ppDBText33: TppDBText
        UserName = 'DBText2'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'PRODUTO'
        DataPipeline = ppdbRelGerencialFretePagar
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        Transparent = True
        DataPipelineName = 'ppdbRelGerencialFretePagar'
        mmHeight = 2910
        mmLeft = 1058
        mmTop = 265
        mmWidth = 143934
        BandType = 4
      end
      object ppDBText42: TppDBText
        UserName = 'DBText20'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'VALOR'
        DataPipeline = ppdbRelGerencialFretePagar
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppdbRelGerencialFretePagar'
        mmHeight = 2879
        mmLeft = 147109
        mmTop = 265
        mmWidth = 21167
        BandType = 4
      end
      object pplbVencimentoGerencial2: TppLabel
        UserName = 'Label3'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = '00/00/0000'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 7
        Font.Style = []
        TextAlignment = taRightJustified
        Transparent = True
        mmHeight = 2879
        mmLeft = 173832
        mmTop = 265
        mmWidth = 20638
        BandType = 4
      end
    end
    object ppSummaryBand7: TppSummaryBand
      AlignToBottom = False
      mmBottomOffset = 0
      mmHeight = 11906
      mmPrintPosition = 0
      object ppLabel101: TppLabel
        UserName = 'Label18'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Total Geral'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Name = 'Arial'
        Font.Size = 9
        Font.Style = [fsBold]
        TextAlignment = taCentered
        mmHeight = 3810
        mmLeft = 2646
        mmTop = 1323
        mmWidth = 21960
        BandType = 7
      end
      object ppDBCalc31: TppDBCalc
        UserName = 'DBCalc19'
        HyperlinkColor = clBlue
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        DataField = 'VALOR'
        DataPipeline = ppdbRelGerencialFretePagar
        DisplayFormat = '###,###,##0.00'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4144959
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taRightJustified
        Transparent = True
        DataPipelineName = 'ppdbRelGerencialFretePagar'
        mmHeight = 3387
        mmLeft = 142611
        mmTop = 7938
        mmWidth = 25665
        BandType = 7
      end
      object ppShape37: TppShape
        UserName = 'Shape16'
        Brush.Color = 14144214
        Pen.Color = 4737098
        Shape = stRoundRect
        mmHeight = 4498
        mmLeft = 141288
        mmTop = 3175
        mmWidth = 28310
        BandType = 7
      end
      object ppLabel106: TppLabel
        UserName = 'Label43'
        HyperlinkColor = clBlue
        AutoSize = False
        Border.BorderPositions = []
        Border.Color = clBlack
        Border.Style = psSolid
        Border.Visible = False
        Caption = 'Frete'
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 4868682
        Font.Name = 'Arial'
        Font.Size = 8
        Font.Style = [fsBold]
        TextAlignment = taCentered
        Transparent = True
        mmHeight = 3440
        mmLeft = 142611
        mmTop = 3704
        mmWidth = 25665
        BandType = 7
      end
    end
    object ppGroup4: TppGroup
      BreakName = 'CODCFO'
      DataPipeline = ppdbRelGerencialFretePagar
      KeepTogether = True
      OutlineSettings.CreateNode = True
      NewFile = False
      StartOnOddPage = False
      UserName = 'Group1'
      mmNewColumnThreshold = 0
      mmNewPageThreshold = 0
      DataPipelineName = 'ppdbRelGerencialFretePagar'
      object ppGroupHeaderBand4: TppGroupHeaderBand
        mmBottomOffset = 0
        mmHeight = 5027
        mmPrintPosition = 0
        object ppShape38: TppShape
          UserName = 'Shape1'
          Brush.Color = 3355443
          mmHeight = 4498
          mmLeft = 0
          mmTop = 265
          mmWidth = 197644
          BandType = 3
          GroupNo = 0
        end
        object ppDBText43: TppDBText
          UserName = 'DBText3'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'NOME'
          DataPipeline = ppdbRelGerencialFretePagar
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          Transparent = True
          DataPipelineName = 'ppdbRelGerencialFretePagar'
          mmHeight = 3440
          mmLeft = 1058
          mmTop = 794
          mmWidth = 194998
          BandType = 3
          GroupNo = 0
        end
      end
      object ppGroupFooterBand4: TppGroupFooterBand
        HideWhenOneDetail = False
        mmBottomOffset = 0
        mmHeight = 6085
        mmPrintPosition = 0
        object ppShape39: TppShape
          UserName = 'Shape3'
          Brush.Style = bsClear
          mmHeight = 265
          mmLeft = 49213
          mmTop = 1323
          mmWidth = 147109
          BandType = 5
          GroupNo = 0
        end
        object ppLabel107: TppLabel
          UserName = 'Label21'
          HyperlinkColor = clBlue
          AutoSize = False
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          Caption = 'SubTotal'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          TextAlignment = taCentered
          mmHeight = 3387
          mmLeft = 49477
          mmTop = 1852
          mmWidth = 17727
          BandType = 5
          GroupNo = 0
        end
        object ppDBCalc40: TppDBCalc
          UserName = 'DBCalc15'
          HyperlinkColor = clBlue
          Border.BorderPositions = []
          Border.Color = clBlack
          Border.Style = psSolid
          Border.Visible = False
          DataField = 'VALOR'
          DataPipeline = ppdbRelGerencialFretePagar
          DisplayFormat = '###,###,##0.00'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4144959
          Font.Name = 'Arial'
          Font.Size = 8
          Font.Style = [fsBold]
          ResetGroup = ppGroup4
          TextAlignment = taRightJustified
          Transparent = True
          DataPipelineName = 'ppdbRelGerencialFretePagar'
          mmHeight = 3387
          mmLeft = 173302
          mmTop = 1852
          mmWidth = 21167
          BandType = 5
          GroupNo = 0
        end
      end
    end
    object ppParameterList4: TppParameterList
    end
  end
  object ppdbRelGerencialFretePagar: TppDBPipeline
    DataSource = dsVisaoDetalheFrete
    UserName = 'dbGerencial1'
    Left = 472
    Top = 212
    object ppdbRelGerencialFretePagarppField1: TppField
      Alignment = taRightJustify
      FieldAlias = 'CODCOLIGADA'
      FieldName = 'CODCOLIGADA'
      FieldLength = 0
      DataType = dtInteger
      DisplayWidth = 0
      Position = 0
    end
    object ppdbRelGerencialFretePagarppField2: TppField
      Alignment = taRightJustify
      FieldAlias = 'CODFILIAL'
      FieldName = 'CODFILIAL'
      FieldLength = 0
      DataType = dtInteger
      DisplayWidth = 10
      Position = 1
    end
    object ppdbRelGerencialFretePagarppField3: TppField
      FieldAlias = 'TRANSPORTADORA'
      FieldName = 'TRANSPORTADORA'
      FieldLength = 100
      DisplayWidth = 100
      Position = 2
    end
    object ppdbRelGerencialFretePagarppField4: TppField
      FieldAlias = 'CODCPG'
      FieldName = 'CODCPG'
      FieldLength = 5
      DisplayWidth = 5
      Position = 3
    end
    object ppdbRelGerencialFretePagarppField5: TppField
      FieldAlias = 'CODCCUSTO'
      FieldName = 'CODCCUSTO'
      FieldLength = 25
      DisplayWidth = 25
      Position = 4
    end
    object ppdbRelGerencialFretePagarppField6: TppField
      FieldAlias = 'PRODUTO'
      FieldName = 'PRODUTO'
      FieldLength = 100
      DisplayWidth = 100
      Position = 5
    end
    object ppdbRelGerencialFretePagarppField7: TppField
      FieldAlias = 'CODCFO_TRA'
      FieldName = 'CODCFO_TRA'
      FieldLength = 25
      DisplayWidth = 25
      Position = 6
    end
    object ppdbRelGerencialFretePagarppField8: TppField
      FieldAlias = 'CODTB1FLX'
      FieldName = 'CODTB1FLX'
      FieldLength = 10
      DisplayWidth = 10
      Position = 7
    end
    object ppdbRelGerencialFretePagarppField9: TppField
      FieldAlias = 'DESCRICAO'
      FieldName = 'DESCRICAO'
      FieldLength = 40
      DisplayWidth = 40
      Position = 8
    end
    object ppdbRelGerencialFretePagarppField10: TppField
      Alignment = taRightJustify
      FieldAlias = 'QTDE'
      FieldName = 'QTDE'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 9
    end
    object ppdbRelGerencialFretePagarppField11: TppField
      Alignment = taRightJustify
      FieldAlias = 'VALOR'
      FieldName = 'VALOR'
      FieldLength = 0
      DataType = dtDouble
      DisplayWidth = 10
      Position = 10
    end
  end
end
