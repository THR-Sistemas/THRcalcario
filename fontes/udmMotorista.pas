unit udmMotorista;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmMotorista = class(TDataModule)
    qVisao: TQuery;
    dsVisao: TDataSource;
    qVisaoCODCOLIGADA: TSmallintField;
    qVisaoCODMOTORISTA: TStringField;
    qVisaoNOME: TStringField;
    qVisaoRUA: TStringField;
    qVisaoNUMERO: TStringField;
    qVisaoBAIRRO: TStringField;
    qVisaoCEP: TStringField;
    qVisaoCIDADE: TStringField;
    qVisaoCODETD: TStringField;
    qVisaoCPF: TStringField;
    qVisaoRG: TStringField;
    qVisaoCNH: TStringField;
    qVisaoCLASSECNH: TStringField;
    qVisaoDATACRIACAO: TDateTimeField;
    qVisaoUSUARIOCRIACAO: TStringField;
    qVisaoDATAALTERACAO: TDateTimeField;
    qVisaoUSUARIOALTERACAO: TStringField;
    qEtd: TQuery;
    dsEtd: TDataSource;
    qTra: TQuery;
    qTraCODTRA: TStringField;
    qTraNOME: TStringField;
    dsTra: TDataSource;
    dsCadastro: TDataSource;
    qCadastro: TQuery;
    qCadastroCODCOLIGADA: TSmallintField;
    qCadastroCODMOTORISTA: TStringField;
    qCadastroNOME: TStringField;
    qCadastroRUA: TStringField;
    qCadastroNUMERO: TStringField;
    qCadastroBAIRRO: TStringField;
    qCadastroCEP: TStringField;
    qCadastroCIDADE: TStringField;
    qCadastroCODETD: TStringField;
    qCadastroCPF: TStringField;
    qCadastroRG: TStringField;
    qCadastroCNH: TStringField;
    qCadastroCLASSECNH: TStringField;
    qCadastroDATACRIACAO: TDateTimeField;
    qCadastroUSUARIOCRIACAO: TStringField;
    qCadastroDATAALTERACAO: TDateTimeField;
    qCadastroUSUARIOALTERACAO: TStringField;
    qEtdCODETD: TStringField;
    qEtdNOME: TStringField;
    qCadastroVeiculo: TQuery;
    qCadastroVeiculoCODCOLIGADA: TSmallintField;
    qCadastroVeiculoCODTRANSPORTADORA: TStringField;
    qCadastroVeiculoCODMOTORISTA: TStringField;
    qCadastroVeiculoDATACRIACAO: TDateTimeField;
    qCadastroVeiculoUSUARIOCRIACAO: TStringField;
    qCadastroVeiculoDATAALTERACAO: TDateTimeField;
    qCadastroVeiculoUSUARIOALTERACAO: TStringField;
    qCadastroVeiculoIDVEICULO: TIntegerField;
    dsCadastroVeiculo: TDataSource;
    qVisaoVeiculo: TQuery;
    qVisaoVeiculoCODCOLIGADA: TSmallintField;
    qVisaoVeiculoCODTRANSPORTADORA: TStringField;
    qVisaoVeiculoNOMETRANSPORTADORA: TStringField;
    qVisaoVeiculoIDVEICULO: TIntegerField;
    qVisaoVeiculoDESCRICAO: TStringField;
    qVisaoVeiculoCODMOTORISTA: TStringField;
    qVisaoVeiculoNOMEMOTORISTA: TStringField;
    dsVisaoVeiculo: TDataSource;
    qTransportadora: TQuery;
    qTransportadoraCODTRANSPORTADORA: TStringField;
    qTransportadoraNOME: TStringField;
    dsTransportadora: TDataSource;
    qMotorista: TQuery;
    qMotoristaCODMOTORISTA: TStringField;
    qMotoristaNOME: TStringField;
    dsMotorista: TDataSource;
    dsVeiculo: TDataSource;
    qVeiculo: TQuery;
    qVeiculoIDVEICULO: TIntegerField;
    qVeiculoDESCRICAO: TStringField;
    qMunicipio: TQuery;
    qMunicipioCODMUNICIPIO: TStringField;
    qMunicipioNOMEMUNICIPIO: TStringField;
    dsMunicipio: TDataSource;
    procedure qVisaoAfterScroll(DataSet: TDataSet);
    procedure qCadastroAfterEdit(DataSet: TDataSet);
    procedure qCadastroAfterInsert(DataSet: TDataSet);
    procedure qVisaoVeiculoAfterScroll(DataSet: TDataSet);
    procedure qCadastroVeiculoAfterEdit(DataSet: TDataSet);
    procedure qCadastroVeiculoAfterInsert(DataSet: TDataSet);
    procedure qEtdAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmMotorista: TdmMotorista;

implementation

uses uMain, uFuncCustom, uCadastroMotorista;

{$R *.dfm}

procedure TdmMotorista.qVisaoAfterScroll(DataSet: TDataSet);
begin
  qCadastro.Close;
  qCadastro.Params[0].Value := qVisaoCODCOLIGADA.AsInteger;
  qCadastro.Params[1].Value := qVisaoCODMOTORISTA.AsString; 
  qCadastro.Open;

  if FormAtivo( fCadastroMotorista ) then
     fCadastroMotorista.tsVeiculosShow(Self);
end;

procedure TdmMotorista.qCadastroAfterEdit(DataSet: TDataSet);
begin
  qCadastroUSUARIOALTERACAO.AsString := fMain.Usuario;
  qCadastroDATAALTERACAO.AsDateTime := trunc( Now );
end;

procedure TdmMotorista.qCadastroAfterInsert(DataSet: TDataSet);
begin
  qCadastroUSUARIOCRIACAO.AsString := fMain.Usuario;
  qCadastroDATACRIACAO.AsDateTime := trunc( Now );
end;

procedure TdmMotorista.qVisaoVeiculoAfterScroll(DataSet: TDataSet);
begin
  qCadastroVeiculo.Close;
  qCadastroVeiculo.Params[0].Value := fMain.Empresa ;
  qCadastroVeiculo.Params[1].Value := qVisaoVeiculoCODTRANSPORTADORA.AsString;
  qCadastroVeiculo.Params[2].Value := qVisaoVeiculoCODMOTORISTA.AsString;
  qCadastroVeiculo.Params[3].Value := qVisaoVeiculoIDVEICULO.AsInteger;
  qCadastroVeiculo.Open;
end;

procedure TdmMotorista.qCadastroVeiculoAfterEdit(DataSet: TDataSet);
begin
  qCadastroVeiculoUSUARIOALTERACAO.AsString := fMain.Usuario;
  qCadastroVeiculoDATAALTERACAO.AsDateTime := trunc( Now );
end;

procedure TdmMotorista.qCadastroVeiculoAfterInsert(DataSet: TDataSet);
begin
  qCadastroVeiculoCODCOLIGADA.AsInteger := fMain.Empresa;
  qCadastroVeiculoUSUARIOCRIACAO.AsString := fMain.Usuario;
  qCadastroVeiculoDATACRIACAO.AsDateTime := trunc( Now );
  qCadastroVeiculoCODMOTORISTA.AsString := qCadastroCODMOTORISTA.AsString;
end;

procedure TdmMotorista.qEtdAfterScroll(DataSet: TDataSet);
begin
  qMunicipio.Close;
  qMunicipio.Params[0].Value := qEtdCODETD.AsString;
  qMunicipio.Open;
end;

end.
