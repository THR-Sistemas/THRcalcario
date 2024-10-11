unit udmTransportadora;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmTransportadora = class(TDataModule)
    qVisao: TQuery;
    dsVisao: TDataSource;
    qEtd: TQuery;
    dsEtd: TDataSource;
    qTra: TQuery;
    qTraCODTRA: TStringField;
    qTraNOME: TStringField;
    dsTra: TDataSource;
    dsCadastro: TDataSource;
    qCadastro: TQuery;
    qEtdCODETD: TStringField;
    qEtdNOME: TStringField;
    qVisaoCODCOLIGADA: TSmallintField;
    qVisaoCODTRANSPORTADORA: TStringField;
    qVisaoNOME: TStringField;
    qVisaoRUA: TStringField;
    qVisaoNUMERO: TStringField;
    qVisaoBAIRRO: TStringField;
    qVisaoCEP: TStringField;
    qVisaoCIDADE: TStringField;
    qVisaoCODETD: TStringField;
    qVisaoCPF: TStringField;
    qVisaoRG: TStringField;
    qVisaoCNPJ: TStringField;
    qVisaoINSCRESTADUAL: TStringField;
    qVisaoDATACRIACAO: TDateTimeField;
    qVisaoUSUARIOCRIACAO: TStringField;
    qVisaoDATAALTERACAO: TDateTimeField;
    qVisaoUSUARIOALTERACAO: TStringField;
    qCadastroCODCOLIGADA: TSmallintField;
    qCadastroCODTRANSPORTADORA: TStringField;
    qCadastroNOME: TStringField;
    qCadastroRUA: TStringField;
    qCadastroNUMERO: TStringField;
    qCadastroBAIRRO: TStringField;
    qCadastroCEP: TStringField;
    qCadastroCIDADE: TStringField;
    qCadastroCODETD: TStringField;
    qCadastroCPF: TStringField;
    qCadastroRG: TStringField;
    qCadastroCNPJ: TStringField;
    qCadastroINSCRESTADUAL: TStringField;
    qCadastroDATACRIACAO: TDateTimeField;
    qCadastroUSUARIOCRIACAO: TStringField;
    qCadastroDATAALTERACAO: TDateTimeField;
    qCadastroUSUARIOALTERACAO: TStringField;
    qVisaoVeiculo: TQuery;
    dsVisaoVeiculo: TDataSource;
    qVeiculo: TQuery;
    dsVeiculo: TDataSource;
    qVeiculoIDVEICULO: TIntegerField;
    qVeiculoDESCRICAO: TStringField;
    qTransportadora: TQuery;
    dsTransportadora: TDataSource;
    qTransportadoraCODTRANSPORTADORA: TStringField;
    qTransportadoraNOME: TStringField;
    qVisaoVeiculoCODCOLIGADA: TSmallintField;
    qVisaoVeiculoCODTRANSPORTADORA: TStringField;
    qVisaoVeiculoNOMETRANSPORTADORA: TStringField;
    qVisaoVeiculoIDVEICULO: TIntegerField;
    qVisaoVeiculoDESCRICAO: TStringField;
    qMotorista: TQuery;
    dsMotorista: TDataSource;
    qMotoristaCODMOTORISTA: TStringField;
    qMotoristaNOME: TStringField;
    qCadastroVeiculo: TQuery;
    dsCadastroVeiculo: TDataSource;
    qCadastroVeiculoCODCOLIGADA: TSmallintField;
    qCadastroVeiculoCODTRANSPORTADORA: TStringField;
    qCadastroVeiculoCODMOTORISTA: TStringField;
    qCadastroVeiculoDATACRIACAO: TDateTimeField;
    qCadastroVeiculoUSUARIOCRIACAO: TStringField;
    qCadastroVeiculoDATAALTERACAO: TDateTimeField;
    qCadastroVeiculoUSUARIOALTERACAO: TStringField;
    qCadastroVeiculoIDVEICULO: TIntegerField;
    qMunicipio: TQuery;
    dsMunicipio: TDataSource;
    qMunicipioCODMUNICIPIO: TStringField;
    qMunicipioNOMEMUNICIPIO: TStringField;
    qCadastroCODTRA: TStringField;
    qCadastroCODCFO: TStringField;
    qCadastroCODCOLCFO: TSmallintField;
    qVeiculoPLACA: TStringField;
    qCadastroCONTROLAFRETE: TStringField;
    qCadastroVeiculoCODFILIAL: TIntegerField;
    qCadastroCODCCUSTO: TStringField;
    qCadastroCODCPG: TStringField;
    qVisaoVeiculoPLACA: TStringField;
    procedure qVisaoAfterScroll(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure qCadastroAfterInsert(DataSet: TDataSet);
    procedure qCadastroAfterEdit(DataSet: TDataSet);
    procedure qVisaoVeiculoAfterScroll(DataSet: TDataSet);
    procedure qCadastroVeiculoAfterEdit(DataSet: TDataSet);
    procedure qCadastroVeiculoAfterInsert(DataSet: TDataSet);
    procedure qEtdAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
  public
    SqlMotorista, SqlTransportadora: String;
    { Public declarations }
  end;

var
  dmTransportadora: TdmTransportadora;

implementation

uses uMain, uFuncCustom, uCadastroTransportadora, uDM;

{$R *.dfm}

procedure TdmTransportadora.qVisaoAfterScroll(DataSet: TDataSet);
begin
  qCadastro.Close;
  qCadastro.Params[0].Value := qVisaoCODCOLIGADA.AsInteger;
  qCadastro.Params[1].Value := qVisaoCODTRANSPORTADORA.AsString;
  qCadastro.Open;

  if FormAtivo( fCadastroTransportadora ) then
     fCadastroTransportadora.tsVeiculosShow(Self);
end;

procedure TdmTransportadora.DataModuleCreate(Sender: TObject);
begin
  SqlMotorista := ' SELECT * ' ;
  SqlMotorista := SqlMotorista + ' FROM CRMTRANSPORTADORA ';
  SqlMotorista := SqlMotorista + ' WHERE CODCOLIGADA =:CODCOLIGADA ' ;


end;

procedure TdmTransportadora.qCadastroAfterInsert(DataSet: TDataSet);
begin
  qCadastroUSUARIOCRIACAO.AsString := fMain.Usuario;
  qCadastroDATACRIACAO.AsDateTime := trunc( Now );
end;

procedure TdmTransportadora.qCadastroAfterEdit(DataSet: TDataSet);
begin
  qCadastroUSUARIOALTERACAO.AsString := fMain.Usuario;
  qCadastroDATAALTERACAO.AsDateTime := trunc( Now );
end;

procedure TdmTransportadora.qVisaoVeiculoAfterScroll(DataSet: TDataSet);
begin
  qCadastroVeiculo.Close;
  qCadastroVeiculo.Params[0].Value := fMain.Empresa ;
  qCadastroVeiculo.Params[1].Value := qVisaoVeiculoCODTRANSPORTADORA.AsString;
//  qCadastroVeiculo.Params[2].Value := qVisaoVeiculoCODMOTORISTA.AsString;
  qCadastroVeiculo.Params[2].Value := qVisaoVeiculoIDVEICULO.AsInteger;
  qCadastroVeiculo.Open;
end;

procedure TdmTransportadora.qCadastroVeiculoAfterEdit(DataSet: TDataSet);
begin
  qCadastroVeiculoUSUARIOALTERACAO.AsString := fMain.Usuario;
  qCadastroVeiculoDATAALTERACAO.AsDateTime := trunc( Now );
end;

procedure TdmTransportadora.qCadastroVeiculoAfterInsert(DataSet: TDataSet);
begin
  DM.qParametro.Close;
  DM.qParametro.Params[0].Value := fMain.Empresa;
  DM.qParametro.Open;

  qCadastroVeiculoCODCOLIGADA.AsInteger := fMain.Empresa;
  qCadastroVeiculoUSUARIOCRIACAO.AsString := fMain.Usuario;
  qCadastroVeiculoDATACRIACAO.AsDateTime := trunc( Now );
  qCadastroVeiculoCODTRANSPORTADORA.AsString := qCadastroCODTRANSPORTADORA.AsString;
  qCadastroVeiculoCODFILIAL.Value := DM.qParametroCODFILIALINTEGRACAO.Value;
end;

procedure TdmTransportadora.qEtdAfterScroll(DataSet: TDataSet);
begin
  qMunicipio.Close;
  qMunicipio.Params[0].Value := qEtdCODETD.AsString;
  qMunicipio.Open;
end;

end.
