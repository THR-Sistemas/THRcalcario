unit udmRelFat;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TdmRelFat = class(TDataModule)
    qryVisao: TQuery;
    dtsVisao: TDataSource;
    qryVisaoCODCOLIGADA: TSmallintField;
    qryVisaoIDRELACFATURA: TIntegerField;
    qryVisaoCODFILIAL: TIntegerField;
    qryVisaoCODTB1FL: TStringField;
    qryVisaoIDPRD: TIntegerField;
    qryVisaoFILIAL: TStringField;
    qryVisaoDESCRICAO: TStringField;
    qryVisaoCODIGOPRD: TStringField;
    qryVisaoNOMEFANTASIA: TStringField;
    qryCadastro: TQuery;
    dtsCadastro: TDataSource;
    qryCadastroCODCOLIGADA: TSmallintField;
    qryCadastroIDRELACFATURA: TIntegerField;
    qryCadastroCODFILIAL: TIntegerField;
    qryCadastroCODTB1FL: TStringField;
    qryCadastroIDPRD: TIntegerField;
    qryFilial: TQuery;
    qryPlano: TQuery;
    qryProduto: TQuery;
    dtsFilial: TDataSource;
    dtsPlano: TDataSource;
    dtsProduto: TDataSource;
    qryPlanoCODTB1FLX: TStringField;
    qryPlanoDESCRICAO: TStringField;
    qryFilialCODFILIAL: TSmallintField;
    qryFilialNOME: TStringField;
    qryProdutoIDPRD: TIntegerField;
    qryProdutoCODIGOPRD: TStringField;
    qryProdutoNOMEFANTASIA: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryVisaoAfterScroll(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    sqlVisao: String;
  end;

var
  dmRelFat: TdmRelFat;

implementation

{$R *.dfm}

procedure TdmRelFat.DataModuleCreate(Sender: TObject);
begin
  sqlVisao := 'SELECT A.* , B.NOME FILIAL, C.DESCRICAO, D.CODIGOPRD, D.NOMEFANTASIA ' ;
  sqlVisao := sqlVisao + ' FROM CRMRELACFATURAMENTO A ' ;
  sqlVisao := sqlVisao + ' INNER JOIN GFILIAL B ON B.CODCOLIGADA = A.CODCOLIGADA AND B.CODFILIAL = A.CODFILIAL ' ;
  sqlVisao := sqlVisao + ' INNER JOIN FTB1 C ON C.CODCOLIGADA = B.CODCOLIGADA AND C.CODTB1FLX = A.CODTB1FL ' ;
  sqlVisao := sqlVisao + ' INNER JOIN TPRD D ON D.CODCOLIGADA = C.CODCOLIGADA AND D.IDPRD = A.IDPRD ' ;
  sqlVisao := sqlVisao + ' WHERE A.CODCOLIGADA = :CODCOLIGADA' ;

end;

procedure TdmRelFat.qryVisaoAfterScroll(DataSet: TDataSet);
begin
  qryCadastro.Close;
  qryCadastro.Open;
end;

end.
