unit udmDePara;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmDePara = class(TDataModule)
    qVisao: TQuery;
    dsVisao: TDataSource;
    dsCadastro: TDataSource;
    qCadastro: TQuery;
    qCliente: TQuery;
    dsCliente: TDataSource;
    qClienteCODCOLIGADA: TSmallintField;
    qClienteCODCFO: TStringField;
    qClienteNOME: TStringField;
    qVisaoItem: TQuery;
    dsVisaoItem: TDataSource;
    qProduto: TQuery;
    dsProduto: TDataSource;
    qProdutoIDPRD: TIntegerField;
    qProdutoCODIGOPRD: TStringField;
    qProdutoNOMEFANTASIA: TStringField;
    qIndice: TQuery;
    dsIndice: TDataSource;
    qIndiceCODINDICE: TStringField;
    qIndiceDESCRICAO: TStringField;
    qCadastroItem: TQuery;
    dsCadastroItem: TDataSource;
    qVisaoCODCOLIGADA: TSmallintField;
    qVisaoIDCLIENTEDEPARA: TIntegerField;
    qVisaoCODCFO: TStringField;
    qVisaoCODCOLCFO: TSmallintField;
    qVisaoNOME: TStringField;
    qVisaoNOMEFANTASIA: TStringField;
    qCadastroCODCOLIGADA: TSmallintField;
    qCadastroIDCLIENTEDEPARA: TIntegerField;
    qCadastroCODCFO: TStringField;
    qCadastroCODCOLCFO: TSmallintField;
    qVisaoItemCODCOLIGADA: TSmallintField;
    qVisaoItemCODIGOPRDDE: TStringField;
    qVisaoItemCODIGOPRDPARA: TStringField;
    qVisaoItemIDCLIENTEDEPARA: TIntegerField;
    qVisaoItemCODIGODE: TStringField;
    qVisaoItemDESCRICAOD: TStringField;
    qVisaoItemCODIGOPARA: TStringField;
    qVisaoItemDESCRICAOPARA: TStringField;
    qCadastroItemCODCOLIGADA: TSmallintField;
    qCadastroItemCODIGOPRDDE: TStringField;
    qCadastroItemCODIGOPRDPARA: TStringField;
    qCadastroItemIDCLIENTEDEPARA: TIntegerField;
    procedure DataModuleCreate(Sender: TObject);
    procedure qVisaoAfterScroll(DataSet: TDataSet);
    procedure qVisaoAfterOpen(DataSet: TDataSet);
    procedure qCadastroAfterScroll(DataSet: TDataSet);
    procedure qCadastroAfterOpen(DataSet: TDataSet);
    procedure qCadastroItemAfterPost(DataSet: TDataSet);
    procedure qVisaoItemAfterScroll(DataSet: TDataSet);
    procedure qVisaoItemAfterOpen(DataSet: TDataSet);
    procedure qCadastroItemAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
  public
    sqlMotorista: String;
    { Public declarations }
  end;

var
  dmDePara: TdmDePara;

implementation

uses uMain, uFuncCustom, uCadastroVeiculo, uDM;

{$R *.dfm}

procedure TdmDePara.DataModuleCreate(Sender: TObject);
begin
  SqlMotorista := ' select A.*, B.NOME, B.NOMEFANTASIA ' +
                  ' from CRMCLIENTEDEPARAPRODUTO A, FCFO B '+
                  ' WHERE A.CODCFO = B.CODCFO ' +
                  ' AND A.CODCOLCFO = B.CODCOLIGADA  ' ;

end;


procedure TdmDePara.qVisaoAfterScroll(DataSet: TDataSet);
begin
  qCadastro.Close;
  qCadastro.Params[0].Value := fMain.Empresa;
  qCadastro.Params[1].Value := qVisaoIDCLIENTEDEPARA.AsInteger;
  qCadastro.Open;
end;

procedure TdmDePara.qVisaoAfterOpen(DataSet: TDataSet);
begin
  qCadastro.Close;
  qCadastro.Params[0].Value := fMain.Empresa;
  qCadastro.Params[1].Value := qVisaoIDCLIENTEDEPARA.AsInteger;
  qCadastro.Open;
end;

procedure TdmDePara.qCadastroAfterScroll(DataSet: TDataSet);
begin
  qVisaoItem.Close;
  qVisaoItem.Params[0].Value := fMain.Empresa;
  qVisaoItem.Params[1].Value := qCadastroIDCLIENTEDEPARA.AsInteger;
  qVisaoItem.Open;
end;

procedure TdmDePara.qCadastroAfterOpen(DataSet: TDataSet);
begin
  qVisaoItem.Close;
  qVisaoItem.Params[0].Value := fMain.Empresa;
  qVisaoItem.Params[1].Value := qCadastroIDCLIENTEDEPARA.AsInteger;
  qVisaoItem.Open;
end;

procedure TdmDePara.qCadastroItemAfterPost(DataSet: TDataSet);
begin
  qVisaoItem.Close;
  qVisaoItem.Params[0].Value := fMain.Empresa;
  qVisaoItem.Params[1].Value := qCadastroIDCLIENTEDEPARA.AsInteger;
  qVisaoItem.Open;
end;

procedure TdmDePara.qVisaoItemAfterScroll(DataSet: TDataSet);
begin
  qCadastroItem.Close;
  qCadastroItem.Params[0].Value := fMain.Empresa;
  qCadastroItem.Params[1].Value := qVisaoItemIDCLIENTEDEPARA.AsInteger;
  qCadastroItem.Params[2].Value := qVisaoItemCODIGOPRDDE.AsString;
  qCadastroItem.Params[3].Value := qVisaoItemCODIGOPRDPARA.AsString;

  qCadastroItem.Open;
end;

procedure TdmDePara.qVisaoItemAfterOpen(DataSet: TDataSet);
begin
  qCadastroItem.Close;
  qCadastroItem.Params[0].Value := fMain.Empresa;
  qCadastroItem.Params[1].Value := qVisaoItemIDCLIENTEDEPARA.AsInteger;
  qCadastroItem.Params[2].Value := qVisaoItemCODIGOPRDDE.AsString;
  qCadastroItem.Params[3].Value := qVisaoItemCODIGOPRDPARA.AsString;
  qCadastroItem.Open;
end;

procedure TdmDePara.qCadastroItemAfterInsert(DataSet: TDataSet);
begin
  qCadastroItemCODCOLIGADA.AsInteger := fMain.Empresa;
  qCadastroItemIDCLIENTEDEPARA.AsInteger := qCadastroIDCLIENTEDEPARA.AsInteger;
end;

end.
