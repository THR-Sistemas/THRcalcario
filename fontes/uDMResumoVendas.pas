unit uDMResumoVendas;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmResumoVendas = class(TDataModule)
    qVisaoResumo: TQuery;
    dsVisaoResumo: TDataSource;
    qVisaoResumoCODCFO: TStringField;
    qVisaoResumoNOME: TStringField;
    qVisaoResumoNOMEFANTASIA: TStringField;
    qVisaoResumoRUA: TStringField;
    qVisaoResumoNUMERO: TStringField;
    qVisaoResumoCIDADE: TStringField;
    qVisaoResumoCEP: TStringField;
    qVisaoResumoBAIRRO: TStringField;
    qVisaoResumoTELEFONE: TStringField;
    qVisaoResumoTELEX: TStringField;
    qVisaoResumoVALORDENTRO: TFloatField;
    qVisaoResumoVALORFORA: TFloatField;
    qVisaoResumoVRPEDIDOS: TFloatField;
    qryDireita: TQuery;
    dtsDireita: TDataSource;
    qryEsquerda: TQuery;
    dtsEsquerda: TDataSource;
    qryDireitaCODCFO: TStringField;
    qryDireitaNOME: TStringField;
    qryDireitaNOMEFANTASIA: TStringField;
    qryDireitaRUA: TStringField;
    qryDireitaNUMERO: TStringField;
    qryDireitaCIDADE: TStringField;
    qryDireitaCEP: TStringField;
    qryDireitaBAIRRO: TStringField;
    qryDireitaTELEFONE: TStringField;
    qryDireitaTELEX: TStringField;
    qryDireitaVALORDENTRO: TFloatField;
    qryDireitaNUMEROMOV: TStringField;
    qryEsquerdaCODCFO: TStringField;
    qryEsquerdaNOME: TStringField;
    qryEsquerdaNOMEFANTASIA: TStringField;
    qryEsquerdaRUA: TStringField;
    qryEsquerdaNUMERO: TStringField;
    qryEsquerdaCIDADE: TStringField;
    qryEsquerdaCEP: TStringField;
    qryEsquerdaBAIRRO: TStringField;
    qryEsquerdaTELEFONE: TStringField;
    qryEsquerdaTELEX: TStringField;
    qryEsquerdaVALORFORA: TFloatField;
    qryEsquerdaNUMEROMOV: TStringField;
    qryDireitaIDMOV: TIntegerField;
    qryEsquerdaIDMOV: TIntegerField;
    qVisaoResumoCODCOLIGADA: TSmallintField;
    qVisaoResumoPERCENTUAL: TFloatField;
    qVisaoResumoPERCENTUALCLIENTE: TFloatField;
    qryBaixo: TQuery;
    dtsBaixo: TDataSource;
    qryBaixoIDMOV: TIntegerField;
    qryBaixoNSEQITMMOV: TIntegerField;
    qryBaixoCODIGOPRD: TStringField;
    qryBaixoDESCRICAO: TStringField;
    qryBaixoQUANTIDADE: TFloatField;
    qryEsquerdaCODTMV: TStringField;
    qryDireitaCODTMV: TStringField;
    qryEsquerdaPLACA: TStringField;
    qryDireitaPLACA: TStringField;
    qryEsquerdaCODFILIAL: TSmallintField;
    procedure qVisaoResumoAfterScroll(DataSet: TDataSet);
    procedure qVisaoResumoBeforeOpen(DataSet: TDataSet);
    procedure qryEsquerdaAfterScroll(DataSet: TDataSet);
    procedure qryEsquerdaAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmResumoVendas: TdmResumoVendas;

implementation

uses uFuncCustom, untResumoVendas, uMain;

{$R *.dfm}

procedure TdmResumoVendas.qVisaoResumoAfterScroll(DataSet: TDataSet);
begin
  IF FormAtivo( fResumoVendas ) THEN
  BEGIN
    qryDireita.Close;
    qryDireita.ParamByName( 'P_CODCOLIGADA' ).AsInteger := fMain.Empresa;
    qryDireita.ParamByName( 'P_DATAEMISSAOINI' ).AsDateTime := fResumoVendas.edDataINi.Date;
    qryDireita.ParamByName( 'P_DATAEMISSAOFIM' ).AsDateTime := fResumoVendas.edDataFim.Date;
    qryDireita.ParamByName( 'CODCFO' ).AsString := qVisaoResumoCODCFO.AsString;
    qryDireita.Open;

    qryEsquerda.Close;
    qryEsquerda.ParamByName( 'P_CODCOLIGADA' ).AsInteger := fMain.Empresa;
    qryEsquerda.ParamByName( 'P_DATAEMISSAOINI' ).AsDateTime := fResumoVendas.edDataINi.Date;
    qryEsquerda.ParamByName( 'P_DATAEMISSAOFIM' ).AsDateTime := fResumoVendas.edDataFim.Date;
    qryEsquerda.ParamByName( 'CODCFO' ).AsString := qVisaoResumoCODCFO.AsString;
    qryEsquerda.Open;
  END;
end;

procedure TdmResumoVendas.qVisaoResumoBeforeOpen(DataSet: TDataSet);
begin
  IF FormAtivo( fResumoVendas ) THEN
  BEGIN
    qryDireita.Close;
    qryDireita.ParamByName( 'P_CODCOLIGADA' ).AsInteger := fMain.Empresa;
    qryDireita.ParamByName( 'P_DATAEMISSAOINI' ).AsDateTime := fResumoVendas.edDataINi.Date;
    qryDireita.ParamByName( 'P_DATAEMISSAOFIM' ).AsDateTime := fResumoVendas.edDataFim.Date;
    qryDireita.ParamByName( 'CODCFO' ).AsString := qVisaoResumoCODCFO.AsString;
    qryDireita.Open;

    qryEsquerda.Close;
    qryEsquerda.ParamByName( 'P_CODCOLIGADA' ).AsInteger := fMain.Empresa;
    qryEsquerda.ParamByName( 'P_DATAEMISSAOINI' ).AsDateTime := fResumoVendas.edDataINi.Date;
    qryEsquerda.ParamByName( 'P_DATAEMISSAOFIM' ).AsDateTime := fResumoVendas.edDataFim.Date;
    qryEsquerda.ParamByName( 'CODCFO' ).AsString := qVisaoResumoCODCFO.AsString;
    qryEsquerda.Open;
  END;
end;

procedure TdmResumoVendas.qryEsquerdaAfterScroll(DataSet: TDataSet);
begin
  qryBaixo.Close;
  qryBaixo.Params[0].AsInteger := fMain.Empresa;
  qryBaixo.Params[1].AsInteger := qryEsquerdaIDMOV.AsInteger;
  qryBaixo.Open;
end;

procedure TdmResumoVendas.qryEsquerdaAfterOpen(DataSet: TDataSet);
begin
  qryBaixo.Close;
  qryBaixo.Params[0].AsInteger := fMain.Empresa;
  qryBaixo.Params[1].AsInteger := qryEsquerdaIDMOV.AsInteger;
  qryBaixo.Open;
end;

end.
