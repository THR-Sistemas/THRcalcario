unit udmTabelaPreco;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmTabelaPreco = class(TDataModule)
    qVisao: TQuery;
    dsVisao: TDataSource;
    dsCadastro: TDataSource;
    qCadastro: TQuery;
    qVisaoCODCOLIGADA: TSmallintField;
    qVisaoIDINDEX: TIntegerField;
    qVisaoCODCFO: TStringField;
    qVisaoCODCOLCFO: TSmallintField;
    qVisaoDATACRIACAO: TDateTimeField;
    qVisaoUSUARIOCRIACAO: TStringField;
    qVisaoDATAALTERACAO: TDateTimeField;
    qVisaoUSUARIOALTERACAO: TStringField;
    qVisaoCODINDICE: TStringField;
    qVisaoNOME: TStringField;
    qVisaoNOMEFANTASIA: TStringField;
    qCliente: TQuery;
    dsCliente: TDataSource;
    qClienteCODCOLIGADA: TSmallintField;
    qClienteCODCFO: TStringField;
    qClienteNOME: TStringField;
    qCadastroCODCOLIGADA: TSmallintField;
    qCadastroIDINDEX: TIntegerField;
    qCadastroCODCFO: TStringField;
    qCadastroCODCOLCFO: TSmallintField;
    qCadastroDATACRIACAO: TDateTimeField;
    qCadastroUSUARIOCRIACAO: TStringField;
    qCadastroDATAALTERACAO: TDateTimeField;
    qCadastroUSUARIOALTERACAO: TStringField;
    qCadastroCODINDICE: TStringField;
    qVisaoItem: TQuery;
    dsVisaoItem: TDataSource;
    qVisaoItemCODCOLIGADA: TSmallintField;
    qVisaoItemIDINDEX: TIntegerField;
    qVisaoItemIDPRD: TIntegerField;
    qVisaoItemUNITARIO: TFloatField;
    qVisaoItemDATACRIACAO: TDateTimeField;
    qVisaoItemUSUARIOCRIACAO: TStringField;
    qVisaoItemDATAALTERACAO: TDateTimeField;
    qVisaoItemUSUARIOALTERACAO: TStringField;
    qVisaoItemCODINDICE: TStringField;
    qVisaoItemCODIGOPRD: TStringField;
    qVisaoItemNOMEFANTASIA: TStringField;
    qVisaoItemSEQUENCIAL: TIntegerField;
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
    qCadastroItemCODCOLIGADA: TSmallintField;
    qCadastroItemIDINDEX: TIntegerField;
    qCadastroItemIDPRD: TIntegerField;
    qCadastroItemUNITARIO: TFloatField;
    qCadastroItemDATACRIACAO: TDateTimeField;
    qCadastroItemUSUARIOCRIACAO: TStringField;
    qCadastroItemDATAALTERACAO: TDateTimeField;
    qCadastroItemUSUARIOALTERACAO: TStringField;
    qCadastroItemCODINDICE: TStringField;
    qCadastroItemSEQUENCIAL: TIntegerField;
    qCadastroItemIDPRD2: TStringField;
    qProdutoIDPRD2: TStringField;
    qCadastroItemVRUNITFRETE: TFloatField;
    qVisaoPERCENTUALCLIENTE: TFloatField;
    qCadastroPERCENTUALCLIENTE: TFloatField;
    qCadastroItemCOEFICIENTE: TFloatField;
    qCadastroItemVROP1: TFloatField;
    qCadastroItemVROP2: TFloatField;
    dsFCXA: TDataSource;
    qFCXA: TQuery;
    qFCXACODCXA: TStringField;
    qFCXADESCRICAO: TStringField;
    qCadastroCODCXAGERENCIAL: TStringField;
    qCadastroCODCCUSTOGERENCIAL: TStringField;
    dsGCCUSTO: TDataSource;
    qGCCUSTO: TQuery;
    qGCCUSTOCODCCUSTO: TStringField;
    qGCCUSTONOME: TStringField;
    qCadastroCODCPG: TStringField;
    dsTCPG: TDataSource;
    qTCPG: TQuery;
    qTCPGCODCPG: TStringField;
    qTCPGNOME: TStringField;
    qCadastroItemVRFRETE2: TFloatField;
    qCadastroItemVRFRETE: TFloatField;
    qCadastroCODCCUSTOGERENCIALCOMPRA: TStringField;
    procedure qCadastroAfterEdit(DataSet: TDataSet);
    procedure qCadastroAfterInsert(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure qVisaoAfterScroll(DataSet: TDataSet);
    procedure qVisaoAfterOpen(DataSet: TDataSet);
    procedure qCadastroAfterScroll(DataSet: TDataSet);
    procedure qCadastroAfterOpen(DataSet: TDataSet);
    procedure qCadastroItemAfterPost(DataSet: TDataSet);
    procedure qVisaoItemAfterScroll(DataSet: TDataSet);
    procedure qVisaoItemAfterOpen(DataSet: TDataSet);
    procedure qCadastroItemAfterInsert(DataSet: TDataSet);
    procedure qCadastroItemAfterEdit(DataSet: TDataSet);
    procedure qCadastroItemUNITARIOChange(Sender: TField);
  private
    { Private declarations }
  public
    sqlMotorista: String;
    { Public declarations }
  end;

var
  dmTabelaPreco: TdmTabelaPreco;

implementation

uses uMain, uFuncCustom, uCadastroVeiculo, uDM;

{$R *.dfm}

procedure TdmTabelaPreco.qCadastroAfterEdit(DataSet: TDataSet);
begin
  qCadastroUSUARIOALTERACAO.AsString := fMain.Usuario;
  qCadastroDATAALTERACAO.AsDateTime := trunc( Now );
end;

procedure TdmTabelaPreco.qCadastroAfterInsert(DataSet: TDataSet);
begin
  qCadastroUSUARIOCRIACAO.AsString := fMain.Usuario;
  qCadastroDATACRIACAO.AsDateTime := trunc( Now );
  qCadastroIDINDEX.AsInteger := 0;
end;

procedure TdmTabelaPreco.DataModuleCreate(Sender: TObject);
begin
  SqlMotorista := ' SELECT A.*, C.NOME, C.NOMEFANTASIA FROM CRMINDEX A, FCFO C ';
  SqlMotorista := SqlMotorista  + ' WHERE A.CODCFO = C.CODCFO ' ;
  SqlMotorista := SqlMotorista  + ' AND A.CODCOLCFO = C.CODCOLIGADA  ' ;

  DM.qParTotal.Close;
  DM.qParTotal.Params[0].Value := fMain.Empresa;
  DM.qParTotal.Open;

  qFCXA.Close;
  qFCXA.Params[0].Value := fMain.Empresa;

  if DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString <> '' then
    qFCXA.Open;

  qGCCUSTO.Close;
  qGCCUSTO.Params[0].Value := fMain.Empresa;

  if DM.qParTotal.FieldByName('ALIASGERENCIAL').AsString <> '' then
    qGCCUSTO.Open;

  qTCPG.Close;
  qTCPG.Params[0].Value := fMain.Empresa;
  qTCPG.Open;
end;


procedure TdmTabelaPreco.qVisaoAfterScroll(DataSet: TDataSet);
begin
  qCadastro.Close;
  qCadastro.Params[0].Value := fMain.Empresa;
  qCadastro.Params[1].Value := qVisaoIDINDEX.AsInteger;
  qCadastro.Open;
end;

procedure TdmTabelaPreco.qVisaoAfterOpen(DataSet: TDataSet);
begin
  qCadastro.Close;
  qCadastro.Params[0].Value := fMain.Empresa;
  qCadastro.Params[1].Value := qVisaoIDINDEX.AsInteger;
  qCadastro.Open;
end;

procedure TdmTabelaPreco.qCadastroAfterScroll(DataSet: TDataSet);
begin
  qVisaoItem.Close;
  qVisaoItem.Params[0].Value := fMain.Empresa;
  qVisaoItem.Params[1].Value := qCadastroIDINDEX.AsInteger;
  qVisaoItem.Open;
end;

procedure TdmTabelaPreco.qCadastroAfterOpen(DataSet: TDataSet);
begin
  qVisaoItem.Close;
  qVisaoItem.Params[0].Value := fMain.Empresa;
  qVisaoItem.Params[1].Value := qCadastroIDINDEX.AsInteger;
  qVisaoItem.Open;
end;

procedure TdmTabelaPreco.qCadastroItemAfterPost(DataSet: TDataSet);
begin
  qVisaoItem.Close;
  qVisaoItem.Params[0].Value := fMain.Empresa;
  qVisaoItem.Params[1].Value := qCadastroIDINDEX.AsInteger;
  qVisaoItem.Open;
end;

procedure TdmTabelaPreco.qVisaoItemAfterScroll(DataSet: TDataSet);
begin
  qCadastroItem.Close;
  qCadastroItem.Params[0].Value := fMain.Empresa;
  qCadastroItem.Params[1].Value := qVisaoItemIDINDEX.AsInteger;
  qCadastroItem.Params[2].Value := qVisaoItemSEQUENCIAL.AsInteger;
  qCadastroItem.Open;
end;

procedure TdmTabelaPreco.qVisaoItemAfterOpen(DataSet: TDataSet);
begin
  qCadastroItem.Close;
  qCadastroItem.Params[0].Value := fMain.Empresa;
  qCadastroItem.Params[1].Value := qVisaoItemIDINDEX.AsInteger;
  qCadastroItem.Params[2].Value := qVisaoItemSEQUENCIAL.AsInteger;
  qCadastroItem.Open;
end;

procedure TdmTabelaPreco.qCadastroItemAfterInsert(DataSet: TDataSet);
begin
  qCadastroItemCODCOLIGADA.AsInteger := fMain.Empresa;
  qCadastroItemIDINDEX.AsInteger := qCadastroIDINDEX.AsInteger;
  qCadastroItemDATACRIACAO.AsDateTime := trunc( now );
  qCadastroItemUSUARIOCRIACAO.AsString := fMain.Usuario;

  dm.QAux.Close;
  dm.QAux.SQL.Clear;
  DM.QAux.SQL.Add( ' SELECT ISNULL( MAX( SEQUENCIAL ), 0 ) +1 ULTIMO FROM CRMITMINDEX WHERE CODCOLIGADA = ' + IntToStr( fMain.Empresa ) );
  DM.QAux.SQL.Add( ' AND IDINDEX = ' + IntToStr( qCadastroIDINDEX.AsInteger ) );
  DM.QAux.Open;

  qCadastroItemSEQUENCIAL.AsInteger := DM.QAux.FIELDBYNAME( 'ULTIMO' ).AsInteger;

end;

procedure TdmTabelaPreco.qCadastroItemAfterEdit(DataSet: TDataSet);
begin
  qCadastroItemDATAALTERACAO.AsDateTime := trunc( now );
  qCadastroItemUSUARIOALTERACAO.AsString := fMain.Usuario;
end;

procedure TdmTabelaPreco.qCadastroItemUNITARIOChange(Sender: TField);
begin
  qCadastroItemVROP1.Value := qCadastroItemUNITARIO.Value;
end;

end.
