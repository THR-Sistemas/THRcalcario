unit udmVeiculo;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmVeiculo = class(TDataModule)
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
    qVisaoIDVEICULO: TIntegerField;
    qVisaoDESCRICAO: TStringField;
    qVisaoTIPO: TStringField;
    qVisaoPLACA: TStringField;
    qVisaoTARA: TFloatField;
    qVisaoPESOLIQUIDO: TFloatField;
    qVisaoDATACRIACAO: TDateTimeField;
    qVisaoUSUARIOCRIACAO: TStringField;
    qVisaoDATAALTERACAO: TDateTimeField;
    qVisaoUSUARIOALTERACAO: TStringField;
    qCadastroCODCOLIGADA: TSmallintField;
    qCadastroIDVEICULO: TIntegerField;
    qCadastroDESCRICAO: TStringField;
    qCadastroTIPO: TStringField;
    qCadastroPLACA: TStringField;
    qCadastroTARA: TFloatField;
    qCadastroPESOLIQUIDO: TFloatField;
    qCadastroDATACRIACAO: TDateTimeField;
    qCadastroUSUARIOCRIACAO: TStringField;
    qCadastroDATAALTERACAO: TDateTimeField;
    qCadastroUSUARIOALTERACAO: TStringField;
    qTipoVeiculo: TQuery;
    dsTipoVeiculo: TDataSource;
    qTipoVeiculoIDTIPOVEICULO: TIntegerField;
    qTipoVeiculoDESCRICAO: TStringField;
    qCadastroIDTIPOVEICULO: TIntegerField;
    qCadastroCODETD: TStringField;
    qCadastroCODFILIAL: TIntegerField;
    procedure qVisaoAfterScroll(DataSet: TDataSet);
    procedure qCadastroAfterEdit(DataSet: TDataSet);
    procedure qCadastroAfterInsert(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    sqlMotorista: String;
    { Public declarations }
  end;

var
  dmVeiculo: TdmVeiculo;

implementation

uses uMain, uFuncCustom, uCadastroVeiculo, uDM;

{$R *.dfm}

procedure TdmVeiculo.qVisaoAfterScroll(DataSet: TDataSet);
begin
  qCadastro.Close;
  qCadastro.Params[0].Value := qVisaoCODCOLIGADA.AsInteger;
  qCadastro.Params[1].Value := qVisaoIDVEICULO.AsString; 
  qCadastro.Open;


end;

procedure TdmVeiculo.qCadastroAfterEdit(DataSet: TDataSet);
begin
  qCadastroUSUARIOALTERACAO.AsString := fMain.Usuario;
  qCadastroDATAALTERACAO.AsDateTime := trunc( Now );
end;

procedure TdmVeiculo.qCadastroAfterInsert(DataSet: TDataSet);
begin
  DM.qParametro.Close;
  DM.qParametro.Params[0].Value := fMain.Empresa;
  DM.qParametro.Open;

  qCadastroCODFILIAL.Value := DM.qParametroCODFILIALINTEGRACAO.Value;
  qCadastroTARA.Value := 0;
  qCadastroPESOLIQUIDO.Value := 0;
  qCadastroUSUARIOCRIACAO.AsString := fMain.Usuario;
  qCadastroDATACRIACAO.AsDateTime := trunc( Now );
end;

procedure TdmVeiculo.DataModuleCreate(Sender: TObject);
begin
  SqlMotorista := 'SELECT * FROM CRMVEICULO WHERE CODCOLIGADA =:CODCOLIGADA ' ;

end;


end.
