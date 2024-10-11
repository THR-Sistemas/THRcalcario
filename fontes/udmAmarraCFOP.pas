unit udmAmarraCFOP;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmAmarraCFOP = class(TDataModule)
    qryVisao: TQuery;
    dtsVisao: TDataSource;
    qryVisaoCODCOLIGADA: TSmallintField;
    qryVisaoIDCFOCFOP: TIntegerField;
    qryVisaoDESCRICAO: TStringField;
    qryVisaoIDPRD: TIntegerField;
    qryVisaoCODTCF: TStringField;
    qryVisaoIDREGIAO: TIntegerField;
    qryVisaoCODIGOPRD: TStringField;
    qryVisaoDESCRICAOPRODUTO: TStringField;
    qryVisaoCODREGIAO: TStringField;
    qryVisaoDESCRICAOREGIAO: TStringField;
    qryVisaoDESCRICAOTCF: TStringField;
    qryCadastro: TQuery;
    dtsCadastro: TDataSource;
    qryCadastroCODCOLIGADA: TSmallintField;
    qryCadastroIDCFOCFOP: TIntegerField;
    qryCadastroDESCRICAO: TStringField;
    qryCadastroIDPRD: TIntegerField;
    qryCadastroCODTCF: TStringField;
    qryCadastroIDREGIAO: TIntegerField;
    qryProduto: TQuery;
    dtsProduto: TDataSource;
    qryProdutoIDPRD: TIntegerField;
    qryProdutoCODIGOPRD: TStringField;
    qryProdutoNOMEFANTASIA: TStringField;
    qryTCF: TQuery;
    dtsTCF: TDataSource;
    qryTCFCODTCF: TStringField;
    qryTCFDESCRICAO: TStringField;
    qryRegiao: TQuery;
    dtsRegiao: TDataSource;
    qryRegiaoIDREGIAO: TSmallintField;
    qryRegiaoCODREGIAO: TStringField;
    qryRegiaoDESCRICAO: TStringField;
    dtsNat: TDataSource;
    qryNat: TQuery;
    qryNatIDNAT: TIntegerField;
    qryNatCODNAT: TStringField;
    qryNatNOME: TStringField;
    qryCadastroCODETDREGIAO: TStringField;
    qryCadastroIDNAT: TIntegerField;
    qryCadastroEOUR: TSmallintField;
    qryVisaoIDNAT: TIntegerField;
    qryVisaoCODETDREGIAO: TStringField;
    qryVisaoCODNAT: TStringField;
    qryVisaoDESCRNAT: TStringField;
    dtsTipoNF: TDataSource;
    qryTipoNF: TQuery;
    qryTipoNFIDTIPONF: TIntegerField;
    qryTipoNFDESCRICAO: TStringField;
    qryCadastroIDTIPONF: TIntegerField;
    qryCadastroIDNATALTERNATIVO: TIntegerField;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryVisaoAfterScroll(DataSet: TDataSet);
    procedure qryVisaoAfterOpen(DataSet: TDataSet);
    procedure qryCadastroAfterInsert(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    sqlVisao: string;
  end;

var
  dmAmarraCFOP: TdmAmarraCFOP;

implementation

uses untCadastroAmarracao, uFuncCustom;

{$R *.dfm}

procedure TdmAmarraCFOP.DataModuleCreate(Sender: TObject);
begin
  sqlVisao := ' SELECT A.*, B.CODIGOPRD, B.NOMEFANTASIA DESCRICAOPRODUTO, C.CODREGIAO,  ' ;
  sqlVisao := sqlVisao + ' C.DESCRICAO DESCRICAOREGIAO, D.CODNAT, D.NOME DESCRNAT,  ' ;
  sqlVisao := sqlVisao + ' F.DESCRICAO DESCRICAOTCF ' ;
  sqlVisao := sqlVisao + ' FROM CRMCFOCFOP A, TPRD B, DREGIAO C, FTCF F, DNATUREZA D  ' ;
  sqlVisao := sqlVisao + ' WHERE A.CODCOLIGADA = :CODCOLIGADA ' ;
  sqlVisao := sqlVisao + ' AND A.CODCOLIGADA = B.CODCOLIGADA ' ;
  sqlVisao := sqlVisao + ' AND A.IDPRD *= B.IDPRD ' ;
  sqlVisao := sqlVisao + ' AND F.CODTCF = A.CODTCF ' ;
  sqlVisao := sqlVisao + ' AND C.CODCOLIGADA = A.CODCOLIGADA ' ;
  sqlVisao := sqlVisao + ' AND C.IDREGIAO =* A.IDREGIAO ' ;
  sqlVisao := sqlVisao + ' AND A.CODCOLIGADA = F.CODCOLIGADA ' ;
  sqlVisao := sqlVisao + ' AND A.CODCOLIGADA = D.CODCOLIGADA ' ;
  sqlVisao := sqlVisao + ' AND A.IDNAT = D.IDNAT ' ;

end;

procedure TdmAmarraCFOP.qryVisaoAfterScroll(DataSet: TDataSet);
begin
  qryCadastro.Close;
  qryCadastro.Params[0].Value := qryVisaoCODCOLIGADA.AsInteger;
  qryCadastro.Params[1].Value := qryVisaoIDCFOCFOP.AsInteger;
  qryCadastro.Open;

  IF FormAtivo( frmCadatroAmarracao ) then
  begin
    frmCadatroAmarracao.RadioGroup1.ItemIndex := qryCadastroEOUR.AsInteger;

    if frmCadatroAmarracao.RadioGroup1.ItemIndex = 0 THEN
    begin
      frmCadatroAmarracao.dbEstado.ReadOnly := False;
      frmCadatroAmarracao.JvDBLookupCombo1.ReadOnly := true;
      frmCadatroAmarracao.JvDBLookupCombo2.ReadOnly := true;
    end
    else
    begin
      frmCadatroAmarracao.dbEstado.ReadOnly := true;
      frmCadatroAmarracao.JvDBLookupCombo1.ReadOnly := false;
      frmCadatroAmarracao.JvDBLookupCombo2.ReadOnly := false;
    end;
  end;
end;

procedure TdmAmarraCFOP.qryVisaoAfterOpen(DataSet: TDataSet);
begin
  qryCadastro.Close;
  qryCadastro.Params[0].Value := qryVisaoCODCOLIGADA.AsInteger;
  qryCadastro.Params[1].Value := qryVisaoIDCFOCFOP.AsInteger;
  qryCadastro.Open;

  IF FormAtivo( frmCadatroAmarracao ) then
  begin
    frmCadatroAmarracao.RadioGroup1.ItemIndex := qryCadastroEOUR.AsInteger;

    if frmCadatroAmarracao.RadioGroup1.ItemIndex = 0 THEN
    begin
      frmCadatroAmarracao.dbEstado.ReadOnly := False;
      frmCadatroAmarracao.JvDBLookupCombo1.ReadOnly := true;
      frmCadatroAmarracao.JvDBLookupCombo2.ReadOnly := true;
    end
    else
    begin
      frmCadatroAmarracao.dbEstado.ReadOnly := true;
      frmCadatroAmarracao.JvDBLookupCombo1.ReadOnly := false;
      frmCadatroAmarracao.JvDBLookupCombo2.ReadOnly := false;
    end;
  end;
end;

procedure TdmAmarraCFOP.qryCadastroAfterInsert(DataSet: TDataSet);
begin
  qryCadastroIDTIPONF.AsInteger := 1;
end;

end.
