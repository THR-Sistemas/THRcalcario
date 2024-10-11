unit udmBI;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmBI = class(TDataModule)
    qVisao: TQuery;
    dsVisao: TDataSource;
    dsCadastro: TDataSource;
    qCadastro: TQuery;
    qVisaoCODCOLIGADA: TIntegerField;
    qVisaoIDCRMBI: TIntegerField;
    qVisaoDESCRICAO: TStringField;
    qVisaoINSTRUCAO: TMemoField;
    qCadastroCODCOLIGADA: TIntegerField;
    qCadastroIDCRMBI: TIntegerField;
    qCadastroDESCRICAO: TStringField;
    qCadastroINSTRUCAO: TMemoField;
    procedure qVisaoAfterOpen(DataSet: TDataSet);
    procedure qVisaoAfterScroll(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmBI: TdmBI;

implementation

uses uMain;

{$R *.dfm}

procedure TdmBI.qVisaoAfterOpen(DataSet: TDataSet);
begin
  qCadastro.Close;
  qCadastro.Params[0].Value := fMain.Empresa;
  qCadastro.Params[1].Value := qVisaoIDCRMBI.AsInteger;
  qCadastro.Open;
end;

procedure TdmBI.qVisaoAfterScroll(DataSet: TDataSet);
begin
  qCadastro.Close;
  qCadastro.Params[0].Value := fMain.Empresa;
  qCadastro.Params[1].Value := qVisaoIDCRMBI.AsInteger;
  qCadastro.Open;
end;

procedure TdmBI.DataModuleCreate(Sender: TObject);
begin
  qVisao.Close;
  qVisao.Params[0].AsInteger := fMain.Empresa;
  qVisao.Open;
end;

end.
