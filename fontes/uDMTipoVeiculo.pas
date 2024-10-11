unit uDMTipoVeiculo;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmTipoVeiculo = class(TDataModule)
    qVisao: TQuery;
    qCadastro: TQuery;
    dsVisao: TDataSource;
    qVisaoIDTIPOVEICULO: TIntegerField;
    qVisaoDESCRICAO: TStringField;
    qVisaoHSEGUNDAPESAGEM: TSmallintField;
    dsCadastro: TDataSource;
    qCadastroIDTIPOVEICULO: TIntegerField;
    qCadastroDESCRICAO: TStringField;
    qCadastroHSEGUNDAPESAGEM: TSmallintField;
    procedure qVisaoAfterScroll(DataSet: TDataSet);
    procedure qVisaoAfterOpen(DataSet: TDataSet);
    procedure qCadastroAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmTipoVeiculo: TdmTipoVeiculo;

implementation

uses uDM, uCadastroTipoVeiculo;

{$R *.dfm}

procedure TdmTipoVeiculo.qVisaoAfterScroll(DataSet: TDataSet);
begin
  qCadastro.Close;
  qCadastro.Params[0].Value := qVisaoIDTIPOVEICULO.AsInteger;
  qCadastro.Open;
end;

procedure TdmTipoVeiculo.qVisaoAfterOpen(DataSet: TDataSet);
begin
  qCadastro.Close;
  qCadastro.Params[0].Value := qVisaoIDTIPOVEICULO.AsInteger;
  qCadastro.Open;

end;

procedure TdmTipoVeiculo.qCadastroAfterInsert(DataSet: TDataSet);
begin
//  fCadastroTipoVeiculo.mudanca := false;
    qCadastroHSEGUNDAPESAGEM.AsInteger := 1;

end;

end.
